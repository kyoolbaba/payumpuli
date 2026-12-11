-- =====================================================================
-- DRAFT: target construction for the PayU merchant risk models.
-- Extends Nikhil's snippet (C2 in convo.md). Redshift-style SQL (his
-- snippet uses DATEDIFF(days, ...)).
--
-- NOT RUN YET. Items marked TBC have to be confirmed against the data:
--   * column spelling: mid__c vs mid__c, hold_type__c vs hold_type__c
--   * join key between opportunity_mv and transactions (prod_mid__c?)
--   * how far back risk_status_detail_history_mv goes (all sample rows
--     are dated 2023-04-23)
-- =====================================================================

-- Parameters (set these in one place)
--   :cutoff_date  = last date of reliable data (e.g. extraction date)
--   :min_hold_days = 30

WITH
-- 1. Nikhil's logic: every change of Current_Status on a Post Hold record
status_history AS (
    SELECT
        CAST(b.mid__c AS BIGINT)            AS merchant_id,      -- TBC spelling
        b.id                                 AS hold_record_id,
        b.risk_hold_reason__c                AS hold_reason,      -- generic free text, often blank
        c.createddate,
        c.oldvalue,
        c.newvalue,
        LEAD(c.createddate) OVER (
            PARTITION BY b.id                -- Nikhil partitions by merchant; per record is the same
            ORDER BY c.createddate           -- for Post Hold (one record per merchant x hold type)
        ) AS next_createddate
    FROM salesforce.risk_status_detail_mv b
    JOIN salesforce.risk_status_detail_history_mv c
      ON b.id = c.parentid
     AND c.field = 'Current_Status__c'
    WHERE b.hold_type__c = 'Post Hold'
      AND COALESCE(b.isdeleted, FALSE) = FALSE
      AND COALESCE(c.isdeleted, FALSE) = FALSE
),

-- 2. One row per hold episode (Not On Hold -> On Hold)
holds AS (
    SELECT
        merchant_id,
        hold_reason,
        createddate       AS hold_start_date,
        next_createddate  AS hold_end_date,          -- NULL = still on hold
        DATEDIFF(day, createddate, COALESCE(next_createddate, :cutoff_date)) AS hold_days,
        CASE
            WHEN next_createddate IS NOT NULL
                 AND DATEDIFF(day, createddate, next_createddate) >= :min_hold_days THEN 1
            -- FIX vs snippet: an open hold only counts once it is >= 30 days old at cut-off
            WHEN next_createddate IS NULL
                 AND DATEDIFF(day, createddate, :cutoff_date) >= :min_hold_days THEN 1
            ELSE 0
        END AS qualifying_hold,
        CASE WHEN next_createddate IS NULL
                  AND DATEDIFF(day, createddate, :cutoff_date) < :min_hold_days
             THEN 1 ELSE 0 END AS censored_hold           -- outcome not yet known: exclude
    FROM status_history
    WHERE oldvalue = 'Not On Hold'
      AND newvalue = 'On Hold'
),

-- 3. Merchant master: one row per merchant (dedupe opportunities)
merchant AS (
    SELECT
        CAST(prod_mid__c AS BIGINT) AS merchant_id,       -- TBC: prod_mid__c / merchant_id__c / name
        MIN(createddate)           AS opp_created_date,
        MAX(mcc_code__c)            AS mcc_code,
        MAX(leadsource)            AS lead_source,
        MAX(integration_type__c)    AS integration_type,
        MAX(settlement_status__c)   AS current_settlement_status
    FROM salesforce.opportunity_mv
    WHERE COALESCE(isdeleted, FALSE) = FALSE
    GROUP BY 1
),

-- 4. Transaction activity (onboarding proxy = first successful transaction)
txn_activity AS (
    SELECT
        merchant_id,
        MIN(created_timestamp) AS first_txn_date,
        MAX(created_timestamp) AS last_txn_date
    FROM consolidated_db.transactions
    WHERE COALESCE(test_transaction, 0) = 0
      AND action = 'capture'                         -- TBC: definition of a successful txn
    GROUP BY 1
)

-- 5a. PayU's onboarding-model label (for reference / comparison):
--     risky = qualifying Post Hold that starts within 3 months of onboarding
SELECT
    m.merchant_id,
    COALESCE(t.first_txn_date, m.opp_created_date) AS onboard_date,
    MAX(CASE WHEN h.qualifying_hold = 1
              AND h.hold_start_date <  DATEADD(month, 3, COALESCE(t.first_txn_date, m.opp_created_date))
             THEN 1 ELSE 0 END) AS risky_onboarding_label
FROM merchant m
LEFT JOIN txn_activity t ON t.merchant_id = m.merchant_id
LEFT JOIN holds h        ON h.merchant_id = m.merchant_id
GROUP BY 1, 2;

-- 5b. B-Score label (snapshot design) -- sketch, run per snapshot date :S
--   eligible  = merchant transacted in the 180 days before :S
--               AND not on hold at :S
--   label = 1 if a qualifying hold starts in (:S, :S + Y days]
--             (X-transaction cap to be added once X is chosen)
--   exclude  = censored holds, and snapshots where :S + Y > :cutoff_date
--   features = built only from transactions with created_timestamp < :S
