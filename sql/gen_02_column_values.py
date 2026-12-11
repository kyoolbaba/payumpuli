import sys, openpyxl
inv, out = sys.argv[1], sys.argv[2]
wb = openpyxl.load_workbook(inv, read_only=True)
cols = {ws.title: [str(r[1]) for r in ws.iter_rows(values_only=True) if r and isinstance(r[0], (int, float))] for ws in wb.worksheets}

TXN = 'consolidated_db.transactions'
DAY = 'created_time_id = 20261209'
SF_BOOL = {'isdeleted','isprivate','isclosed','iswon','hasopportunitylineitem','hasopenactivity','hasoverduetask'}

def txt(c, n=80):
    if c in SF_BOOL:
        return f"CASE WHEN {c} THEN 'true' WHEN NOT {c} THEN 'false' END"
    return f"LEFT(CAST({c} AS VARCHAR(500)), {n})"

def chunks(lst, k):
    return [lst[i:i+k] for i in range(0, len(lst), k)]

# ---------- column classes (values shown ONLY for 'cat') ----------
txn_cat = ['source','action','mode','city','state','country','card_issuing_bank','card_scheme','card_type',
 'card_program','bank_name','ibibo_code','currency_code','is_emi_eligible_bin','is_authorized_by_bank',
 'is_atmpin_card','is_onusotp','payment_gateway_id','pgname','pgname_final','status_code','txn_type',
 'pg_response','is_filterlog','is_invoice','payment_source','payment_flow','riskaction','amount_exclusion_flag',
 'is_filter_card','is_ol_txn','is_mcp','is_enach_recurring','is_enach_consent','is_zion','dcc_flag',
 'payment_merchant_type','purchase_from','plan_description','plan_name','soft_delete','test_transaction',
 'device_brand','device_family','device_model','os_family','os_major','os_minor','os_patch','os_patch_minor',
 'browser_family','browser_major','browser_minor','browser_patch','is_token','storecard_type']
opp_cat = ['isdeleted','recordtypeid','isprivate','stagename','probability','type','leadsource','isclosed','iswon',
 'forecastcategory','forecastcategoryname','hasopportunitylineitem','fiscalquarter','fiscalyear','hasopenactivity',
 'hasoverduetask','activation_status_onboarding__c','activation_status__c','active__c','bank_verification_status__c',
 'campaign_medium__c','campaign_name__c','campaign_source__c','campaign_term__c','credit_underwriting_status__c',
 'enable_mcp__c','fee_model__c','integration_type__c','mat_status__c','mcc_code__c','merchant_platform__c',
 'partner_source__c','new_merchant_business_type_requested__c','platform_new__c','pricing_negotiation_status__c',
 'productlabel__c','product_name__c','product__c','profile_verification_status__c','quality_score__c',
 'risk_hold_reason__c','risk_unhold_reason__c','eligible_for_dlcm__c','settlement_currency__c','settlement_status__c',
 'merchant_affordability_frequency__c','on_ob_hold__c','need_to_be_evaluated__c','sub_source__c','vertical__c',
 'website_remarks__c','website_status__c','website_version__c','isconverted__c','rate_merchant_affordability__c',
 'total_approved_website_pages__c','total_website_pages__c','business_category_identifier__c',
 'business_entity_identifier__c','business_origin__c','document_status_document_issue__c','lob_status_sending__c',
 'lead_type__c','maintenance_status__c','pan_verification_status__c','business_entity_formula__c',
 'sub_category_identifier__c','delivery_duration_account__c','device_account__c','lob_status_account__c',
 'merchant_business_type_account__c','monthly_expected_sale_account__c','risk_classification_status_account__c',
 'sales_onboarding_status__c','risk_level__c','opp_lead_status__c']
rsd_cat = ['isdeleted','recordtypeid','current_status__c','hold_type__c','risk_hold_reason__c','send_email__c',
 'source_for_risk_hold__c','task_status__c','release_comment__c']
for name, lst, tab in [('txn', txn_cat, 'transactions'), ('opp', opp_cat, 'opportunity_mv'), ('rsd', rsd_cat, 'risk_status_detail_mv')]:
    missing = [c for c in lst if c not in cols[tab]]
    assert not missing, (name, missing)

def fill_query(qid, title, table, clist, where=None, approx=False):
    w = f"\n    WHERE {where}" if where else ""
    cd = "APPROXIMATE COUNT(DISTINCT {c})" if approx else "COUNT(DISTINCT {c})"
    parts = []
    for i, c in enumerate(clist):
        blank = f"SUM(CASE WHEN TRIM(LOWER({txt(c, 50)})) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END)"
        parts.append(("          " if i == 0 else "UNION ALL ") +
            f"SELECT {i+1:>3} AS pos, '{c}' AS col, COUNT(*) AS n_rows, COUNT({c}) AS n_not_null, {blank} AS n_blank_or_na, {cd.format(c=c)} AS n_distinct FROM t")
    return (f"-- {qid} {title}\nWITH t AS (\n    SELECT {', '.join(clist)}\n    FROM {table}{w}\n)\n"
            + "\n".join(parts) + "\nORDER BY pos;\n")

def value_query(qid, title, table, clist, where=None, top=12):
    w = f"\n    WHERE {where}" if where else ""
    parts = []
    for i, c in enumerate(clist):
        parts.append(("              " if i == 0 else "    UNION ALL ") +
            f"SELECT {i+1:>2} AS pos, '{c}' AS col, COALESCE({txt(c, 40)}, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3")
    return (f"-- {qid} {title}\nWITH t AS (\n    SELECT {', '.join(clist)}\n    FROM {table}{w}\n),\nv AS (\n"
            + "\n".join(parts) + "\n),\n"
            "r AS (\n    SELECT pos, col, val, n,\n"
            "           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,\n"
            "           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,\n"
            "           COUNT(*)     OVER (PARTITION BY col) AS n_distinct\n    FROM v\n)\n"
            "SELECT pos, col, MAX(n_distinct) AS n_distinct,\n"
            f"       LISTAGG(CASE WHEN rk <= {top} THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')\n"
            "           WITHIN GROUP (ORDER BY n DESC) AS top_values\n"
            "FROM r\nGROUP BY pos, col\nORDER BY pos;\n")

H = []
H.append(f"""/* =====================================================================
   PayU Merchant Risk: column values pack (2026-12-11)
   "What does every column contain, and what values does it take?"
   Generated from PayU_Table_Column_Inventory.xlsx (97 / 143 / 31 / 9 columns).
   ---------------------------------------------------------------------
   PART V0  Data types of every column (catalog only, instant).
   PART V1  Every column of every table: rows, not-null, blank/'na',
            distinct count. COUNTS ONLY, so no values are shown, including PII.
   PART V2  Top 12 values with % for the CATEGORICAL columns only:
            ONE ROW PER COLUMN, values packed into one cell, e.g.
              payment_flow | 3 | seamless - browser (61.2%) | non-seamless (38.8%) | <NULL> (0.0%)
            Tip (DBeaver): switch the result to Text view, or widen the
            top_values column, before photographing.
   PART V3  Free-text hold comments: keyword buckets only (no text shown).

   NEVER SHOWN AS VALUES: emails, phones, names, addresses, card numbers or
   hashes, UPI handles, IP, cookies, user agents, PAN/GST, URLs, IDs.
   They appear in V1 as counts only.

   BIG-TABLE RULES (Akshat): transactions queries read 1 day ({DAY})
   and at most ~13 named columns each. Salesforce tables are small, so they are read in full.
   Each query has its own ID: photograph as V1-T1.png etc.

   IF A QUERY FAILS WITH "cannot cast type boolean to character varying":
     V0 shows which columns are boolean. For that column, replace
       LEFT(CAST(col AS VARCHAR(500)), 40)
     with
       CASE WHEN col THEN 'true' WHEN NOT col THEN 'false' END
     (and the reverse if a CASE WHEN line fails on a non-boolean column).
   ===================================================================== */

SET statement_timeout TO 1800000;

-- V0 Data types of all columns in the 4 tables (~280 rows; photograph or scroll)
SELECT table_name, ordinal_position AS pos, column_name, data_type
FROM information_schema.columns
WHERE (table_schema = 'consolidated_db' AND table_name = 'transactions')
   OR (table_schema = 'salesforce' AND table_name IN
       ('opportunity_mv','risk_status_detail_mv','risk_status_detail_history_mv'))
ORDER BY table_name, ordinal_position;
-- Short version, only the boolean columns (these need the CASE form above):
-- SELECT table_name, column_name FROM information_schema.columns
-- WHERE data_type = 'boolean' AND table_schema IN ('consolidated_db','salesforce')
--   AND table_name IN ('transactions','opportunity_mv','risk_status_detail_mv','risk_status_detail_history_mv');

""")

H.append("""/* =====================================================================
   PART V1: FILL RATE AND DISTINCT COUNT, EVERY COLUMN (no values shown)
   ===================================================================== */

""")
for i, g in enumerate(chunks(cols['transactions'], 13), 1):
    H.append(fill_query(f"V1-T{i}", f"transactions, 1 day, columns {g[0]} .. {g[-1]}", TXN, g, DAY, approx=True) + "\n")
for i, g in enumerate(chunks(cols['opportunity_mv'], 24), 1):
    H.append(fill_query(f"V1-O{i}", f"opportunity_mv, all rows, columns {g[0]} .. {g[-1]}", 'salesforce.opportunity_mv', g) + "\n")
H.append(fill_query("V1-R1", "risk_status_detail_mv, all 31 columns", 'salesforce.risk_status_detail_mv', cols['risk_status_detail_mv']) + "\n")
H.append(fill_query("V1-H1", "risk_status_detail_history_mv, all 9 columns", 'salesforce.risk_status_detail_history_mv', cols['risk_status_detail_history_mv']) + "\n")

H.append("""
/* =====================================================================
   PART V2: VALUE LISTS FOR CATEGORICAL COLUMNS (one row per column)
   n_distinct = number of different values (values cut to 40 characters).
   ===================================================================== */

""")
for i, g in enumerate(chunks(txn_cat, 10), 1):
    H.append(value_query(f"V2-T{i}", f"transactions, 1 day: {', '.join(g)}", TXN, g, DAY) + "\n")
for i, g in enumerate(chunks(opp_cat, 13), 1):
    H.append(value_query(f"V2-O{i}", f"opportunity_mv: {', '.join(g)}", 'salesforce.opportunity_mv', g) + "\n")
H.append(value_query("V2-R1", "risk_status_detail_mv: " + ', '.join(rsd_cat), 'salesforce.risk_status_detail_mv', rsd_cat, top=20) + "\n")

H.append("""-- V2-H1 History table: values per tracked field (fields with 30 or fewer distinct values only)
WITH v AS (
    SELECT CAST(field AS VARCHAR(100)) AS field,
           CAST(datatype AS VARCHAR(50)) AS datatype,
           COALESCE(LEFT(CAST(newvalue AS VARCHAR(500)), 40), '<NULL>') AS val,
           COUNT(*) AS n
    FROM salesforce.risk_status_detail_history_mv
    GROUP BY 1, 2, 3
),
r AS (
    SELECT field, datatype, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY field), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY field ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY field) AS n_distinct
    FROM v
)
SELECT field, MAX(datatype) AS datatype, MAX(n_distinct) AS n_distinct, SUM(n) AS n_changes,
       LISTAGG(CASE WHEN n_distinct <= 30 AND rk <= 15 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_new_values
FROM r
GROUP BY field
ORDER BY n_changes DESC;

-- V2-N1 Numeric and date columns: ranges (transactions 1 day; Salesforce all rows)
SELECT 'txn.amount' AS col, CAST(MIN(amount) AS VARCHAR(40)) AS min_val, CAST(MAX(amount) AS VARCHAR(40)) AS max_val, CAST(ROUND(AVG(amount), 2) AS VARCHAR(40)) AS avg_val
FROM consolidated_db.transactions WHERE created_time_id = 20261209
UNION ALL SELECT 'txn.created_timestamp', CAST(MIN(created_timestamp) AS VARCHAR(40)), CAST(MAX(created_timestamp) AS VARCHAR(40)), NULL
FROM consolidated_db.transactions WHERE created_time_id = 20261209
UNION ALL SELECT 'txn.updated_timestamp', CAST(MIN(updated_timestamp) AS VARCHAR(40)), CAST(MAX(updated_timestamp) AS VARCHAR(40)), NULL
FROM consolidated_db.transactions WHERE created_time_id = 20261209
UNION ALL SELECT 'opp.amount', CAST(MIN(amount) AS VARCHAR(40)), CAST(MAX(amount) AS VARCHAR(40)), CAST(ROUND(AVG(amount), 2) AS VARCHAR(40))
FROM salesforce.opportunity_mv
UNION ALL SELECT 'opp.closedate', CAST(MIN(closedate) AS VARCHAR(40)), CAST(MAX(closedate) AS VARCHAR(40)), NULL FROM salesforce.opportunity_mv
UNION ALL SELECT 'opp.createddate', CAST(MIN(createddate) AS VARCHAR(40)), CAST(MAX(createddate) AS VARCHAR(40)), NULL FROM salesforce.opportunity_mv
UNION ALL SELECT 'opp.lead_created_date__c', CAST(MIN(lead_created_date__c) AS VARCHAR(40)), CAST(MAX(lead_created_date__c) AS VARCHAR(40)), NULL FROM salesforce.opportunity_mv
UNION ALL SELECT 'opp.settlement_date__c', CAST(MIN(settlement_date__c) AS VARCHAR(40)), CAST(MAX(settlement_date__c) AS VARCHAR(40)), NULL FROM salesforce.opportunity_mv
UNION ALL SELECT 'opp.laststagechangedate', CAST(MIN(laststagechangedate) AS VARCHAR(40)), CAST(MAX(laststagechangedate) AS VARCHAR(40)), NULL FROM salesforce.opportunity_mv
UNION ALL SELECT 'rsd.enforced_date__c', CAST(MIN(enforced_date__c) AS VARCHAR(40)), CAST(MAX(enforced_date__c) AS VARCHAR(40)), NULL FROM salesforce.risk_status_detail_mv
UNION ALL SELECT 'rsd.release_date__c', CAST(MIN(release_date__c) AS VARCHAR(40)), CAST(MAX(release_date__c) AS VARCHAR(40)), NULL FROM salesforce.risk_status_detail_mv
UNION ALL SELECT 'rsd.task_close_date__c', CAST(MIN(task_close_date__c) AS VARCHAR(40)), CAST(MAX(task_close_date__c) AS VARCHAR(40)), NULL FROM salesforce.risk_status_detail_mv
UNION ALL SELECT 'hist.createddate', CAST(MIN(createddate) AS VARCHAR(40)), CAST(MAX(createddate) AS VARCHAR(40)), NULL FROM salesforce.risk_status_detail_history_mv;


/* =====================================================================
   PART V3: FREE-TEXT HOLD COMMENTS (keyword buckets; no text shown)
   These fields may separate fraud holds from KYC or website holds (label quality).
   ===================================================================== */

-- V3-R1 Keyword hits in hold reason, enforcer comments, findings and release comment
WITH t AS (
    SELECT CAST(hold_type__c AS VARCHAR(50)) AS hold_type,
           LOWER(COALESCE(CAST(risk_hold_reason__c       AS VARCHAR(2000)), '') || ' ' ||
                 COALESCE(CAST(comments_by_enforcer__c   AS VARCHAR(2000)), '') || ' ' ||
                 COALESCE(CAST(investigation_findings__c AS VARCHAR(2000)), '') || ' ' ||
                 COALESCE(CAST(release_comment__c        AS VARCHAR(2000)), '')) AS txt
    FROM salesforce.risk_status_detail_mv
)
SELECT hold_type,
       COUNT(*) AS n,
       SUM(CASE WHEN TRIM(txt) = '' THEN 1 ELSE 0 END)                                   AS all_blank,
       SUM(CASE WHEN txt LIKE '%fraud%' THEN 1 ELSE 0 END)                               AS kw_fraud,
       SUM(CASE WHEN txt LIKE '%chargeback%' OR txt LIKE '%cbk%' THEN 1 ELSE 0 END)      AS kw_chargeback,
       SUM(CASE WHEN txt LIKE '%complain%' THEN 1 ELSE 0 END)                            AS kw_complaint,
       SUM(CASE WHEN txt LIKE '%police%' OR txt LIKE '%lea%' OR txt LIKE '%cyber%' OR txt LIKE '%fir %' THEN 1 ELSE 0 END) AS kw_police_lea,
       SUM(CASE WHEN txt LIKE '%gst%' THEN 1 ELSE 0 END)                                 AS kw_gst,
       SUM(CASE WHEN txt LIKE '%website%' OR txt LIKE '%url%' THEN 1 ELSE 0 END)         AS kw_website,
       SUM(CASE WHEN txt LIKE '%kyc%' OR txt LIKE '%document%' THEN 1 ELSE 0 END)        AS kw_kyc_docs,
       SUM(CASE WHEN txt LIKE '%refund%' THEN 1 ELSE 0 END)                              AS kw_refund,
       SUM(CASE WHEN txt LIKE '%velocity%' OR txt LIKE '%spike%' OR txt LIKE '%high volume%' THEN 1 ELSE 0 END) AS kw_velocity,
       SUM(CASE WHEN txt LIKE '%mismatch%' OR txt LIKE '%business model%' OR txt LIKE '%lob%' THEN 1 ELSE 0 END) AS kw_lob_mismatch,
       SUM(CASE WHEN txt LIKE '%gaming%' OR txt LIKE '%betting%' OR txt LIKE '%gambl%' THEN 1 ELSE 0 END) AS kw_gaming_betting
FROM t
GROUP BY 1
ORDER BY n DESC;
-- 'lea' also matches words like 'please'/'release'. Treat kw_police_lea as an upper bound.

/* RUN ORDER: V0 -> V1 (all) -> V2-R1, V2-H1, V2-O* (small tables) -> V2-T* -> V2-N1 -> V3-R1 */
""")
open(out, 'w', encoding='utf-8').write("".join(H))
print("ok")
