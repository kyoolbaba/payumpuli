/* =====================================================================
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

   BIG-TABLE RULES (Akshat): transactions queries read 1 day (created_time_id = 20261209)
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

/* =====================================================================
   PART V1: FILL RATE AND DISTINCT COUNT, EVERY COLUMN (no values shown)
   ===================================================================== */

-- V1-T1 transactions, 1 day, columns s_no .. phone2
WITH t AS (
    SELECT s_no, id, source, merchant_id, merchant_name, merchant_name_clean, amount, action, mode, created_timestamp, updated_timestamp, phone, phone2
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
)
          SELECT   1 AS pos, 's_no' AS col, COUNT(*) AS n_rows, COUNT(s_no) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(s_no AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT s_no) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'id' AS col, COUNT(*) AS n_rows, COUNT(id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT id) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'source' AS col, COUNT(*) AS n_rows, COUNT(source) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(source AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT source) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'merchant_id' AS col, COUNT(*) AS n_rows, COUNT(merchant_id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT merchant_id) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'merchant_name' AS col, COUNT(*) AS n_rows, COUNT(merchant_name) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_name AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT merchant_name) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'merchant_name_clean' AS col, COUNT(*) AS n_rows, COUNT(merchant_name_clean) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_name_clean AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT merchant_name_clean) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'amount' AS col, COUNT(*) AS n_rows, COUNT(amount) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(amount AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT amount) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'action' AS col, COUNT(*) AS n_rows, COUNT(action) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(action AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT action) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'mode' AS col, COUNT(*) AS n_rows, COUNT(mode) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(mode AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT mode) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'created_timestamp' AS col, COUNT(*) AS n_rows, COUNT(created_timestamp) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(created_timestamp AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT created_timestamp) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'updated_timestamp' AS col, COUNT(*) AS n_rows, COUNT(updated_timestamp) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(updated_timestamp AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT updated_timestamp) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'phone' AS col, COUNT(*) AS n_rows, COUNT(phone) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(phone AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT phone) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'phone2' AS col, COUNT(*) AS n_rows, COUNT(phone2) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(phone2 AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT phone2) AS n_distinct FROM t
ORDER BY pos;

-- V1-T2 transactions, 1 day, columns phone_clean .. card_no
WITH t AS (
    SELECT phone_clean, email, email2, email_clean, first_name, last_name, address, city, state, country, zip, ip, card_no
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
)
          SELECT   1 AS pos, 'phone_clean' AS col, COUNT(*) AS n_rows, COUNT(phone_clean) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(phone_clean AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT phone_clean) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'email' AS col, COUNT(*) AS n_rows, COUNT(email) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(email AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT email) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'email2' AS col, COUNT(*) AS n_rows, COUNT(email2) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(email2 AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT email2) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'email_clean' AS col, COUNT(*) AS n_rows, COUNT(email_clean) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(email_clean AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT email_clean) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'first_name' AS col, COUNT(*) AS n_rows, COUNT(first_name) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(first_name AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT first_name) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'last_name' AS col, COUNT(*) AS n_rows, COUNT(last_name) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(last_name AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT last_name) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'address' AS col, COUNT(*) AS n_rows, COUNT(address) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(address AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT address) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'city' AS col, COUNT(*) AS n_rows, COUNT(city) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(city AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT city) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'state' AS col, COUNT(*) AS n_rows, COUNT(state) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(state AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT state) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'country' AS col, COUNT(*) AS n_rows, COUNT(country) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(country AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT country) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'zip' AS col, COUNT(*) AS n_rows, COUNT(zip) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(zip AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT zip) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'ip' AS col, COUNT(*) AS n_rows, COUNT(ip) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(ip AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT ip) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'card_no' AS col, COUNT(*) AS n_rows, COUNT(card_no) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(card_no AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT card_no) AS n_distinct FROM t
ORDER BY pos;

-- V1-T3 transactions, 1 day, columns card_hashed .. currency_code
WITH t AS (
    SELECT card_hashed, name_on_card, card_issuing_bank, card_scheme, card_type, card_program, bank_name, ibibo_code, upi_handle, upi_handle_2, product_info, source_specific_message, currency_code
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
)
          SELECT   1 AS pos, 'card_hashed' AS col, COUNT(*) AS n_rows, COUNT(card_hashed) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(card_hashed AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT card_hashed) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'name_on_card' AS col, COUNT(*) AS n_rows, COUNT(name_on_card) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(name_on_card AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT name_on_card) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'card_issuing_bank' AS col, COUNT(*) AS n_rows, COUNT(card_issuing_bank) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(card_issuing_bank AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT card_issuing_bank) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'card_scheme' AS col, COUNT(*) AS n_rows, COUNT(card_scheme) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(card_scheme AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT card_scheme) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'card_type' AS col, COUNT(*) AS n_rows, COUNT(card_type) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(card_type AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT card_type) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'card_program' AS col, COUNT(*) AS n_rows, COUNT(card_program) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(card_program AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT card_program) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'bank_name' AS col, COUNT(*) AS n_rows, COUNT(bank_name) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(bank_name AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT bank_name) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'ibibo_code' AS col, COUNT(*) AS n_rows, COUNT(ibibo_code) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(ibibo_code AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT ibibo_code) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'upi_handle' AS col, COUNT(*) AS n_rows, COUNT(upi_handle) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(upi_handle AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT upi_handle) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'upi_handle_2' AS col, COUNT(*) AS n_rows, COUNT(upi_handle_2) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(upi_handle_2 AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT upi_handle_2) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'product_info' AS col, COUNT(*) AS n_rows, COUNT(product_info) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(product_info AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT product_info) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'source_specific_message' AS col, COUNT(*) AS n_rows, COUNT(source_specific_message) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(source_specific_message AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT source_specific_message) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'currency_code' AS col, COUNT(*) AS n_rows, COUNT(currency_code) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(currency_code AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT currency_code) AS n_distinct FROM t
ORDER BY pos;

-- V1-T4 transactions, 1 day, columns is_emi_eligible_bin .. payment_source
WITH t AS (
    SELECT is_emi_eligible_bin, is_authorized_by_bank, is_atmpin_card, is_onusotp, payment_gateway_id, pgname, pgname_final, status_code, txn_type, pg_response, is_filterlog, is_invoice, payment_source
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
)
          SELECT   1 AS pos, 'is_emi_eligible_bin' AS col, COUNT(*) AS n_rows, COUNT(is_emi_eligible_bin) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_emi_eligible_bin AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_emi_eligible_bin) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'is_authorized_by_bank' AS col, COUNT(*) AS n_rows, COUNT(is_authorized_by_bank) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_authorized_by_bank AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_authorized_by_bank) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'is_atmpin_card' AS col, COUNT(*) AS n_rows, COUNT(is_atmpin_card) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_atmpin_card AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_atmpin_card) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'is_onusotp' AS col, COUNT(*) AS n_rows, COUNT(is_onusotp) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_onusotp AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_onusotp) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'payment_gateway_id' AS col, COUNT(*) AS n_rows, COUNT(payment_gateway_id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(payment_gateway_id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT payment_gateway_id) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'pgname' AS col, COUNT(*) AS n_rows, COUNT(pgname) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pgname AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT pgname) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'pgname_final' AS col, COUNT(*) AS n_rows, COUNT(pgname_final) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pgname_final AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT pgname_final) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'status_code' AS col, COUNT(*) AS n_rows, COUNT(status_code) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(status_code AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT status_code) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'txn_type' AS col, COUNT(*) AS n_rows, COUNT(txn_type) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(txn_type AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT txn_type) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'pg_response' AS col, COUNT(*) AS n_rows, COUNT(pg_response) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pg_response AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT pg_response) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'is_filterlog' AS col, COUNT(*) AS n_rows, COUNT(is_filterlog) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_filterlog AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_filterlog) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'is_invoice' AS col, COUNT(*) AS n_rows, COUNT(is_invoice) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_invoice AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_invoice) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'payment_source' AS col, COUNT(*) AS n_rows, COUNT(payment_source) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(payment_source AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT payment_source) AS n_distinct FROM t
ORDER BY pos;

-- V1-T5 transactions, 1 day, columns payment_flow .. payment_merchant_type
WITH t AS (
    SELECT payment_flow, riskaction, amount_exclusion_flag, is_filter_card, is_ol_txn, is_mcp, is_enach_recurring, is_enach_consent, is_zion, zion_subscription_id, merchant_txn_id, dcc_flag, payment_merchant_type
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
)
          SELECT   1 AS pos, 'payment_flow' AS col, COUNT(*) AS n_rows, COUNT(payment_flow) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(payment_flow AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT payment_flow) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'riskaction' AS col, COUNT(*) AS n_rows, COUNT(riskaction) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(riskaction AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT riskaction) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'amount_exclusion_flag' AS col, COUNT(*) AS n_rows, COUNT(amount_exclusion_flag) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(amount_exclusion_flag AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT amount_exclusion_flag) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'is_filter_card' AS col, COUNT(*) AS n_rows, COUNT(is_filter_card) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_filter_card AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_filter_card) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'is_ol_txn' AS col, COUNT(*) AS n_rows, COUNT(is_ol_txn) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_ol_txn AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_ol_txn) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'is_mcp' AS col, COUNT(*) AS n_rows, COUNT(is_mcp) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_mcp AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_mcp) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'is_enach_recurring' AS col, COUNT(*) AS n_rows, COUNT(is_enach_recurring) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_enach_recurring AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_enach_recurring) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'is_enach_consent' AS col, COUNT(*) AS n_rows, COUNT(is_enach_consent) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_enach_consent AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_enach_consent) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'is_zion' AS col, COUNT(*) AS n_rows, COUNT(is_zion) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_zion AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_zion) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'zion_subscription_id' AS col, COUNT(*) AS n_rows, COUNT(zion_subscription_id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(zion_subscription_id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT zion_subscription_id) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'merchant_txn_id' AS col, COUNT(*) AS n_rows, COUNT(merchant_txn_id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_txn_id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT merchant_txn_id) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'dcc_flag' AS col, COUNT(*) AS n_rows, COUNT(dcc_flag) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(dcc_flag AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT dcc_flag) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'payment_merchant_type' AS col, COUNT(*) AS n_rows, COUNT(payment_merchant_type) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(payment_merchant_type AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT payment_merchant_type) AS n_distinct FROM t
ORDER BY pos;

-- V1-T6 transactions, 1 day, columns purchase_from .. device_family
WITH t AS (
    SELECT purchase_from, plan_description, plan_name, soft_delete, test_transaction, page, req_tracker, created_time_id, cookie_id, user_agent, device_info, device_brand, device_family
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
)
          SELECT   1 AS pos, 'purchase_from' AS col, COUNT(*) AS n_rows, COUNT(purchase_from) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(purchase_from AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT purchase_from) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'plan_description' AS col, COUNT(*) AS n_rows, COUNT(plan_description) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(plan_description AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT plan_description) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'plan_name' AS col, COUNT(*) AS n_rows, COUNT(plan_name) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(plan_name AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT plan_name) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'soft_delete' AS col, COUNT(*) AS n_rows, COUNT(soft_delete) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(soft_delete AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT soft_delete) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'test_transaction' AS col, COUNT(*) AS n_rows, COUNT(test_transaction) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(test_transaction AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT test_transaction) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'page' AS col, COUNT(*) AS n_rows, COUNT(page) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(page AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT page) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'req_tracker' AS col, COUNT(*) AS n_rows, COUNT(req_tracker) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(req_tracker AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT req_tracker) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'created_time_id' AS col, COUNT(*) AS n_rows, COUNT(created_time_id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(created_time_id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT created_time_id) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'cookie_id' AS col, COUNT(*) AS n_rows, COUNT(cookie_id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(cookie_id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT cookie_id) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'user_agent' AS col, COUNT(*) AS n_rows, COUNT(user_agent) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(user_agent AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT user_agent) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'device_info' AS col, COUNT(*) AS n_rows, COUNT(device_info) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(device_info AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT device_info) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'device_brand' AS col, COUNT(*) AS n_rows, COUNT(device_brand) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(device_brand AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT device_brand) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'device_family' AS col, COUNT(*) AS n_rows, COUNT(device_family) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(device_family AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT device_family) AS n_distinct FROM t
ORDER BY pos;

-- V1-T7 transactions, 1 day, columns device_model .. phone_clean_from_upi_handle
WITH t AS (
    SELECT device_model, os_family, os_major, os_minor, os_patch, os_patch_minor, browser_family, browser_major, browser_minor, browser_patch, pipeline_processed_on, soft_delete_marked_on, phone_clean_from_upi_handle
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
)
          SELECT   1 AS pos, 'device_model' AS col, COUNT(*) AS n_rows, COUNT(device_model) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(device_model AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT device_model) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'os_family' AS col, COUNT(*) AS n_rows, COUNT(os_family) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(os_family AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT os_family) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'os_major' AS col, COUNT(*) AS n_rows, COUNT(os_major) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(os_major AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT os_major) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'os_minor' AS col, COUNT(*) AS n_rows, COUNT(os_minor) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(os_minor AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT os_minor) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'os_patch' AS col, COUNT(*) AS n_rows, COUNT(os_patch) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(os_patch AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT os_patch) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'os_patch_minor' AS col, COUNT(*) AS n_rows, COUNT(os_patch_minor) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(os_patch_minor AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT os_patch_minor) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'browser_family' AS col, COUNT(*) AS n_rows, COUNT(browser_family) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(browser_family AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT browser_family) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'browser_major' AS col, COUNT(*) AS n_rows, COUNT(browser_major) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(browser_major AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT browser_major) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'browser_minor' AS col, COUNT(*) AS n_rows, COUNT(browser_minor) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(browser_minor AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT browser_minor) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'browser_patch' AS col, COUNT(*) AS n_rows, COUNT(browser_patch) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(browser_patch AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT browser_patch) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'pipeline_processed_on' AS col, COUNT(*) AS n_rows, COUNT(pipeline_processed_on) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pipeline_processed_on AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT pipeline_processed_on) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'soft_delete_marked_on' AS col, COUNT(*) AS n_rows, COUNT(soft_delete_marked_on) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(soft_delete_marked_on AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT soft_delete_marked_on) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'phone_clean_from_upi_handle' AS col, COUNT(*) AS n_rows, COUNT(phone_clean_from_upi_handle) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(phone_clean_from_upi_handle AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT phone_clean_from_upi_handle) AS n_distinct FROM t
ORDER BY pos;

-- V1-T8 transactions, 1 day, columns bank_card_id .. lastupdated_at
WITH t AS (
    SELECT bank_card_id, is_token, network_token, par, storecard_type, lastupdated_at
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
)
          SELECT   1 AS pos, 'bank_card_id' AS col, COUNT(*) AS n_rows, COUNT(bank_card_id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(bank_card_id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT bank_card_id) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'is_token' AS col, COUNT(*) AS n_rows, COUNT(is_token) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(is_token AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT is_token) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'network_token' AS col, COUNT(*) AS n_rows, COUNT(network_token) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(network_token AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT network_token) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'par' AS col, COUNT(*) AS n_rows, COUNT(par) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(par AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT par) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'storecard_type' AS col, COUNT(*) AS n_rows, COUNT(storecard_type) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(storecard_type AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT storecard_type) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'lastupdated_at' AS col, COUNT(*) AS n_rows, COUNT(lastupdated_at) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastupdated_at AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, APPROXIMATE COUNT(DISTINCT lastupdated_at) AS n_distinct FROM t
ORDER BY pos;

-- V1-O1 opportunity_mv, all rows, columns id .. ownerid
WITH t AS (
    SELECT id, isdeleted, accountid, recordtypeid, isprivate, name, description, stagename, amount, probability, expectedrevenue, totalopportunityquantity, closedate, type, nextstep, leadsource, isclosed, iswon, forecastcategory, forecastcategoryname, campaignid, hasopportunitylineitem, pricebook2id, ownerid
    FROM salesforce.opportunity_mv
)
          SELECT   1 AS pos, 'id' AS col, COUNT(*) AS n_rows, COUNT(id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT id) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'isdeleted' AS col, COUNT(*) AS n_rows, COUNT(isdeleted) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN isdeleted THEN 'true' WHEN NOT isdeleted THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT isdeleted) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'accountid' AS col, COUNT(*) AS n_rows, COUNT(accountid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(accountid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT accountid) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'recordtypeid' AS col, COUNT(*) AS n_rows, COUNT(recordtypeid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(recordtypeid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT recordtypeid) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'isprivate' AS col, COUNT(*) AS n_rows, COUNT(isprivate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN isprivate THEN 'true' WHEN NOT isprivate THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT isprivate) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'name' AS col, COUNT(*) AS n_rows, COUNT(name) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(name AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT name) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'description' AS col, COUNT(*) AS n_rows, COUNT(description) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(description AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT description) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'stagename' AS col, COUNT(*) AS n_rows, COUNT(stagename) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(stagename AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT stagename) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'amount' AS col, COUNT(*) AS n_rows, COUNT(amount) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(amount AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT amount) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'probability' AS col, COUNT(*) AS n_rows, COUNT(probability) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(probability AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT probability) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'expectedrevenue' AS col, COUNT(*) AS n_rows, COUNT(expectedrevenue) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(expectedrevenue AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT expectedrevenue) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'totalopportunityquantity' AS col, COUNT(*) AS n_rows, COUNT(totalopportunityquantity) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(totalopportunityquantity AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT totalopportunityquantity) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'closedate' AS col, COUNT(*) AS n_rows, COUNT(closedate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(closedate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT closedate) AS n_distinct FROM t
UNION ALL SELECT  14 AS pos, 'type' AS col, COUNT(*) AS n_rows, COUNT(type) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(type AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT type) AS n_distinct FROM t
UNION ALL SELECT  15 AS pos, 'nextstep' AS col, COUNT(*) AS n_rows, COUNT(nextstep) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(nextstep AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT nextstep) AS n_distinct FROM t
UNION ALL SELECT  16 AS pos, 'leadsource' AS col, COUNT(*) AS n_rows, COUNT(leadsource) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(leadsource AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT leadsource) AS n_distinct FROM t
UNION ALL SELECT  17 AS pos, 'isclosed' AS col, COUNT(*) AS n_rows, COUNT(isclosed) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN isclosed THEN 'true' WHEN NOT isclosed THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT isclosed) AS n_distinct FROM t
UNION ALL SELECT  18 AS pos, 'iswon' AS col, COUNT(*) AS n_rows, COUNT(iswon) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN iswon THEN 'true' WHEN NOT iswon THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT iswon) AS n_distinct FROM t
UNION ALL SELECT  19 AS pos, 'forecastcategory' AS col, COUNT(*) AS n_rows, COUNT(forecastcategory) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(forecastcategory AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT forecastcategory) AS n_distinct FROM t
UNION ALL SELECT  20 AS pos, 'forecastcategoryname' AS col, COUNT(*) AS n_rows, COUNT(forecastcategoryname) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(forecastcategoryname AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT forecastcategoryname) AS n_distinct FROM t
UNION ALL SELECT  21 AS pos, 'campaignid' AS col, COUNT(*) AS n_rows, COUNT(campaignid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(campaignid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT campaignid) AS n_distinct FROM t
UNION ALL SELECT  22 AS pos, 'hasopportunitylineitem' AS col, COUNT(*) AS n_rows, COUNT(hasopportunitylineitem) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN hasopportunitylineitem THEN 'true' WHEN NOT hasopportunitylineitem THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT hasopportunitylineitem) AS n_distinct FROM t
UNION ALL SELECT  23 AS pos, 'pricebook2id' AS col, COUNT(*) AS n_rows, COUNT(pricebook2id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pricebook2id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT pricebook2id) AS n_distinct FROM t
UNION ALL SELECT  24 AS pos, 'ownerid' AS col, COUNT(*) AS n_rows, COUNT(ownerid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(ownerid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT ownerid) AS n_distinct FROM t
ORDER BY pos;

-- V1-O2 opportunity_mv, all rows, columns createddate .. android_url__c
WITH t AS (
    SELECT createddate, createdbyid, lastmodifieddate, lastmodifiedbyid, systemmodstamp, lastactivitydate, pushcount, laststagechangedate, fiscalquarter, fiscalyear, contactid, lastvieweddate, lastreferenceddate, partneraccountid, syncedquoteid, contractid, hasopenactivity, hasoverduetask, lastamountchangedhistoryid, lastclosedatechangedhistoryid, activation_status_onboarding__c, activation_status__c, active__c, android_url__c
    FROM salesforce.opportunity_mv
)
          SELECT   1 AS pos, 'createddate' AS col, COUNT(*) AS n_rows, COUNT(createddate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(createddate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT createddate) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'createdbyid' AS col, COUNT(*) AS n_rows, COUNT(createdbyid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(createdbyid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT createdbyid) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'lastmodifieddate' AS col, COUNT(*) AS n_rows, COUNT(lastmodifieddate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastmodifieddate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastmodifieddate) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'lastmodifiedbyid' AS col, COUNT(*) AS n_rows, COUNT(lastmodifiedbyid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastmodifiedbyid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastmodifiedbyid) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'systemmodstamp' AS col, COUNT(*) AS n_rows, COUNT(systemmodstamp) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(systemmodstamp AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT systemmodstamp) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'lastactivitydate' AS col, COUNT(*) AS n_rows, COUNT(lastactivitydate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastactivitydate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastactivitydate) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'pushcount' AS col, COUNT(*) AS n_rows, COUNT(pushcount) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pushcount AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT pushcount) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'laststagechangedate' AS col, COUNT(*) AS n_rows, COUNT(laststagechangedate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(laststagechangedate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT laststagechangedate) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'fiscalquarter' AS col, COUNT(*) AS n_rows, COUNT(fiscalquarter) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(fiscalquarter AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT fiscalquarter) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'fiscalyear' AS col, COUNT(*) AS n_rows, COUNT(fiscalyear) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(fiscalyear AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT fiscalyear) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'contactid' AS col, COUNT(*) AS n_rows, COUNT(contactid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(contactid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT contactid) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'lastvieweddate' AS col, COUNT(*) AS n_rows, COUNT(lastvieweddate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastvieweddate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastvieweddate) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'lastreferenceddate' AS col, COUNT(*) AS n_rows, COUNT(lastreferenceddate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastreferenceddate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastreferenceddate) AS n_distinct FROM t
UNION ALL SELECT  14 AS pos, 'partneraccountid' AS col, COUNT(*) AS n_rows, COUNT(partneraccountid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(partneraccountid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT partneraccountid) AS n_distinct FROM t
UNION ALL SELECT  15 AS pos, 'syncedquoteid' AS col, COUNT(*) AS n_rows, COUNT(syncedquoteid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(syncedquoteid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT syncedquoteid) AS n_distinct FROM t
UNION ALL SELECT  16 AS pos, 'contractid' AS col, COUNT(*) AS n_rows, COUNT(contractid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(contractid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT contractid) AS n_distinct FROM t
UNION ALL SELECT  17 AS pos, 'hasopenactivity' AS col, COUNT(*) AS n_rows, COUNT(hasopenactivity) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN hasopenactivity THEN 'true' WHEN NOT hasopenactivity THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT hasopenactivity) AS n_distinct FROM t
UNION ALL SELECT  18 AS pos, 'hasoverduetask' AS col, COUNT(*) AS n_rows, COUNT(hasoverduetask) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN hasoverduetask THEN 'true' WHEN NOT hasoverduetask THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT hasoverduetask) AS n_distinct FROM t
UNION ALL SELECT  19 AS pos, 'lastamountchangedhistoryid' AS col, COUNT(*) AS n_rows, COUNT(lastamountchangedhistoryid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastamountchangedhistoryid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastamountchangedhistoryid) AS n_distinct FROM t
UNION ALL SELECT  20 AS pos, 'lastclosedatechangedhistoryid' AS col, COUNT(*) AS n_rows, COUNT(lastclosedatechangedhistoryid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastclosedatechangedhistoryid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastclosedatechangedhistoryid) AS n_distinct FROM t
UNION ALL SELECT  21 AS pos, 'activation_status_onboarding__c' AS col, COUNT(*) AS n_rows, COUNT(activation_status_onboarding__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(activation_status_onboarding__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT activation_status_onboarding__c) AS n_distinct FROM t
UNION ALL SELECT  22 AS pos, 'activation_status__c' AS col, COUNT(*) AS n_rows, COUNT(activation_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(activation_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT activation_status__c) AS n_distinct FROM t
UNION ALL SELECT  23 AS pos, 'active__c' AS col, COUNT(*) AS n_rows, COUNT(active__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(active__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT active__c) AS n_distinct FROM t
UNION ALL SELECT  24 AS pos, 'android_url__c' AS col, COUNT(*) AS n_rows, COUNT(android_url__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(android_url__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT android_url__c) AS n_distinct FROM t
ORDER BY pos;

-- V1-O3 opportunity_mv, all rows, columns bank_verification_status__c .. mat_status__c
WITH t AS (
    SELECT bank_verification_status__c, partner_id__c, campaign_medium__c, campaign_name__c, campaign_source__c, campaign_term__c, converted_opportunity__c, pan_holder_name_new__c, credit_underwriting_status__c, dm_key__c, lead_created_date__c, display_name__c, email__c, enable_mcp__c, fee_model__c, first_name__c, gst_number__c, identifier__c, integrationinfo__c, integration_type__c, owner_first_name__c, last_name__c, owner_last_name__c, mat_status__c
    FROM salesforce.opportunity_mv
)
          SELECT   1 AS pos, 'bank_verification_status__c' AS col, COUNT(*) AS n_rows, COUNT(bank_verification_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(bank_verification_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT bank_verification_status__c) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'partner_id__c' AS col, COUNT(*) AS n_rows, COUNT(partner_id__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(partner_id__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT partner_id__c) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'campaign_medium__c' AS col, COUNT(*) AS n_rows, COUNT(campaign_medium__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(campaign_medium__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT campaign_medium__c) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'campaign_name__c' AS col, COUNT(*) AS n_rows, COUNT(campaign_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(campaign_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT campaign_name__c) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'campaign_source__c' AS col, COUNT(*) AS n_rows, COUNT(campaign_source__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(campaign_source__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT campaign_source__c) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'campaign_term__c' AS col, COUNT(*) AS n_rows, COUNT(campaign_term__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(campaign_term__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT campaign_term__c) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'converted_opportunity__c' AS col, COUNT(*) AS n_rows, COUNT(converted_opportunity__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(converted_opportunity__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT converted_opportunity__c) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'pan_holder_name_new__c' AS col, COUNT(*) AS n_rows, COUNT(pan_holder_name_new__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pan_holder_name_new__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT pan_holder_name_new__c) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'credit_underwriting_status__c' AS col, COUNT(*) AS n_rows, COUNT(credit_underwriting_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(credit_underwriting_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT credit_underwriting_status__c) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'dm_key__c' AS col, COUNT(*) AS n_rows, COUNT(dm_key__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(dm_key__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT dm_key__c) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'lead_created_date__c' AS col, COUNT(*) AS n_rows, COUNT(lead_created_date__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lead_created_date__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lead_created_date__c) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'display_name__c' AS col, COUNT(*) AS n_rows, COUNT(display_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(display_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT display_name__c) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'email__c' AS col, COUNT(*) AS n_rows, COUNT(email__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(email__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT email__c) AS n_distinct FROM t
UNION ALL SELECT  14 AS pos, 'enable_mcp__c' AS col, COUNT(*) AS n_rows, COUNT(enable_mcp__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(enable_mcp__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT enable_mcp__c) AS n_distinct FROM t
UNION ALL SELECT  15 AS pos, 'fee_model__c' AS col, COUNT(*) AS n_rows, COUNT(fee_model__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(fee_model__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT fee_model__c) AS n_distinct FROM t
UNION ALL SELECT  16 AS pos, 'first_name__c' AS col, COUNT(*) AS n_rows, COUNT(first_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(first_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT first_name__c) AS n_distinct FROM t
UNION ALL SELECT  17 AS pos, 'gst_number__c' AS col, COUNT(*) AS n_rows, COUNT(gst_number__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(gst_number__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT gst_number__c) AS n_distinct FROM t
UNION ALL SELECT  18 AS pos, 'identifier__c' AS col, COUNT(*) AS n_rows, COUNT(identifier__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(identifier__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT identifier__c) AS n_distinct FROM t
UNION ALL SELECT  19 AS pos, 'integrationinfo__c' AS col, COUNT(*) AS n_rows, COUNT(integrationinfo__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(integrationinfo__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT integrationinfo__c) AS n_distinct FROM t
UNION ALL SELECT  20 AS pos, 'integration_type__c' AS col, COUNT(*) AS n_rows, COUNT(integration_type__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(integration_type__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT integration_type__c) AS n_distinct FROM t
UNION ALL SELECT  21 AS pos, 'owner_first_name__c' AS col, COUNT(*) AS n_rows, COUNT(owner_first_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(owner_first_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT owner_first_name__c) AS n_distinct FROM t
UNION ALL SELECT  22 AS pos, 'last_name__c' AS col, COUNT(*) AS n_rows, COUNT(last_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(last_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT last_name__c) AS n_distinct FROM t
UNION ALL SELECT  23 AS pos, 'owner_last_name__c' AS col, COUNT(*) AS n_rows, COUNT(owner_last_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(owner_last_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT owner_last_name__c) AS n_distinct FROM t
UNION ALL SELECT  24 AS pos, 'mat_status__c' AS col, COUNT(*) AS n_rows, COUNT(mat_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(mat_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT mat_status__c) AS n_distinct FROM t
ORDER BY pos;

-- V1-O4 opportunity_mv, all rows, columns mcc_code__c .. quality_score__c
WITH t AS (
    SELECT mcc_code__c, mos_lead_id__c, merchant_id__c, merchant_platform__c, merchant_trading_name__c, mobile__c, partner_source__c, merchant_sub_id__c, ob_hold_reason_email_content__c, e_stamp_number__c, e_stamp__c, new_merchant_business_type_requested__c, parent_opportunity__c, partner_uuid__c, payload_header__c, platform_new__c, pricing_negotiation_status__c, prod_mid__c, prod_merchant_id__c, productlabel__c, product_name__c, product__c, profile_verification_status__c, quality_score__c
    FROM salesforce.opportunity_mv
)
          SELECT   1 AS pos, 'mcc_code__c' AS col, COUNT(*) AS n_rows, COUNT(mcc_code__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(mcc_code__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT mcc_code__c) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'mos_lead_id__c' AS col, COUNT(*) AS n_rows, COUNT(mos_lead_id__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(mos_lead_id__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT mos_lead_id__c) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'merchant_id__c' AS col, COUNT(*) AS n_rows, COUNT(merchant_id__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_id__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT merchant_id__c) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'merchant_platform__c' AS col, COUNT(*) AS n_rows, COUNT(merchant_platform__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_platform__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT merchant_platform__c) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'merchant_trading_name__c' AS col, COUNT(*) AS n_rows, COUNT(merchant_trading_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_trading_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT merchant_trading_name__c) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'mobile__c' AS col, COUNT(*) AS n_rows, COUNT(mobile__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(mobile__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT mobile__c) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'partner_source__c' AS col, COUNT(*) AS n_rows, COUNT(partner_source__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(partner_source__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT partner_source__c) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'merchant_sub_id__c' AS col, COUNT(*) AS n_rows, COUNT(merchant_sub_id__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_sub_id__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT merchant_sub_id__c) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'ob_hold_reason_email_content__c' AS col, COUNT(*) AS n_rows, COUNT(ob_hold_reason_email_content__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(ob_hold_reason_email_content__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT ob_hold_reason_email_content__c) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'e_stamp_number__c' AS col, COUNT(*) AS n_rows, COUNT(e_stamp_number__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(e_stamp_number__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT e_stamp_number__c) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'e_stamp__c' AS col, COUNT(*) AS n_rows, COUNT(e_stamp__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(e_stamp__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT e_stamp__c) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'new_merchant_business_type_requested__c' AS col, COUNT(*) AS n_rows, COUNT(new_merchant_business_type_requested__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(new_merchant_business_type_requested__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT new_merchant_business_type_requested__c) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'parent_opportunity__c' AS col, COUNT(*) AS n_rows, COUNT(parent_opportunity__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(parent_opportunity__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT parent_opportunity__c) AS n_distinct FROM t
UNION ALL SELECT  14 AS pos, 'partner_uuid__c' AS col, COUNT(*) AS n_rows, COUNT(partner_uuid__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(partner_uuid__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT partner_uuid__c) AS n_distinct FROM t
UNION ALL SELECT  15 AS pos, 'payload_header__c' AS col, COUNT(*) AS n_rows, COUNT(payload_header__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(payload_header__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT payload_header__c) AS n_distinct FROM t
UNION ALL SELECT  16 AS pos, 'platform_new__c' AS col, COUNT(*) AS n_rows, COUNT(platform_new__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(platform_new__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT platform_new__c) AS n_distinct FROM t
UNION ALL SELECT  17 AS pos, 'pricing_negotiation_status__c' AS col, COUNT(*) AS n_rows, COUNT(pricing_negotiation_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pricing_negotiation_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT pricing_negotiation_status__c) AS n_distinct FROM t
UNION ALL SELECT  18 AS pos, 'prod_mid__c' AS col, COUNT(*) AS n_rows, COUNT(prod_mid__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(prod_mid__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT prod_mid__c) AS n_distinct FROM t
UNION ALL SELECT  19 AS pos, 'prod_merchant_id__c' AS col, COUNT(*) AS n_rows, COUNT(prod_merchant_id__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(prod_merchant_id__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT prod_merchant_id__c) AS n_distinct FROM t
UNION ALL SELECT  20 AS pos, 'productlabel__c' AS col, COUNT(*) AS n_rows, COUNT(productlabel__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(productlabel__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT productlabel__c) AS n_distinct FROM t
UNION ALL SELECT  21 AS pos, 'product_name__c' AS col, COUNT(*) AS n_rows, COUNT(product_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(product_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT product_name__c) AS n_distinct FROM t
UNION ALL SELECT  22 AS pos, 'product__c' AS col, COUNT(*) AS n_rows, COUNT(product__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(product__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT product__c) AS n_distinct FROM t
UNION ALL SELECT  23 AS pos, 'profile_verification_status__c' AS col, COUNT(*) AS n_rows, COUNT(profile_verification_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(profile_verification_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT profile_verification_status__c) AS n_distinct FROM t
UNION ALL SELECT  24 AS pos, 'quality_score__c' AS col, COUNT(*) AS n_rows, COUNT(quality_score__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(quality_score__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT quality_score__c) AS n_distinct FROM t
ORDER BY pos;

-- V1-O5 opportunity_mv, all rows, columns risk_hold_reason__c .. business_entity_identifier__c
WITH t AS (
    SELECT risk_hold_reason__c, risk_unhold_reason__c, sap_id__c, eligible_for_dlcm__c, settlement_currency__c, settlement_date__c, settlement_status__c, merchant_affordability_frequency__c, on_ob_hold__c, need_to_be_evaluated__c, sub_source__c, vertical__c, website_remarks__c, website_status__c, website_version__c, website__c, ios_url__c, isconverted__c, rate_merchant_affordability__c, total_approved_website_pages__c, total_website_pages__c, description__c, business_category_identifier__c, business_entity_identifier__c
    FROM salesforce.opportunity_mv
)
          SELECT   1 AS pos, 'risk_hold_reason__c' AS col, COUNT(*) AS n_rows, COUNT(risk_hold_reason__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(risk_hold_reason__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT risk_hold_reason__c) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'risk_unhold_reason__c' AS col, COUNT(*) AS n_rows, COUNT(risk_unhold_reason__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(risk_unhold_reason__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT risk_unhold_reason__c) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'sap_id__c' AS col, COUNT(*) AS n_rows, COUNT(sap_id__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(sap_id__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT sap_id__c) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'eligible_for_dlcm__c' AS col, COUNT(*) AS n_rows, COUNT(eligible_for_dlcm__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(eligible_for_dlcm__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT eligible_for_dlcm__c) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'settlement_currency__c' AS col, COUNT(*) AS n_rows, COUNT(settlement_currency__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(settlement_currency__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT settlement_currency__c) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'settlement_date__c' AS col, COUNT(*) AS n_rows, COUNT(settlement_date__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(settlement_date__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT settlement_date__c) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'settlement_status__c' AS col, COUNT(*) AS n_rows, COUNT(settlement_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(settlement_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT settlement_status__c) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'merchant_affordability_frequency__c' AS col, COUNT(*) AS n_rows, COUNT(merchant_affordability_frequency__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_affordability_frequency__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT merchant_affordability_frequency__c) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'on_ob_hold__c' AS col, COUNT(*) AS n_rows, COUNT(on_ob_hold__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(on_ob_hold__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT on_ob_hold__c) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'need_to_be_evaluated__c' AS col, COUNT(*) AS n_rows, COUNT(need_to_be_evaluated__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(need_to_be_evaluated__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT need_to_be_evaluated__c) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'sub_source__c' AS col, COUNT(*) AS n_rows, COUNT(sub_source__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(sub_source__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT sub_source__c) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'vertical__c' AS col, COUNT(*) AS n_rows, COUNT(vertical__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(vertical__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT vertical__c) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'website_remarks__c' AS col, COUNT(*) AS n_rows, COUNT(website_remarks__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(website_remarks__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT website_remarks__c) AS n_distinct FROM t
UNION ALL SELECT  14 AS pos, 'website_status__c' AS col, COUNT(*) AS n_rows, COUNT(website_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(website_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT website_status__c) AS n_distinct FROM t
UNION ALL SELECT  15 AS pos, 'website_version__c' AS col, COUNT(*) AS n_rows, COUNT(website_version__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(website_version__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT website_version__c) AS n_distinct FROM t
UNION ALL SELECT  16 AS pos, 'website__c' AS col, COUNT(*) AS n_rows, COUNT(website__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(website__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT website__c) AS n_distinct FROM t
UNION ALL SELECT  17 AS pos, 'ios_url__c' AS col, COUNT(*) AS n_rows, COUNT(ios_url__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(ios_url__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT ios_url__c) AS n_distinct FROM t
UNION ALL SELECT  18 AS pos, 'isconverted__c' AS col, COUNT(*) AS n_rows, COUNT(isconverted__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(isconverted__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT isconverted__c) AS n_distinct FROM t
UNION ALL SELECT  19 AS pos, 'rate_merchant_affordability__c' AS col, COUNT(*) AS n_rows, COUNT(rate_merchant_affordability__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(rate_merchant_affordability__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT rate_merchant_affordability__c) AS n_distinct FROM t
UNION ALL SELECT  20 AS pos, 'total_approved_website_pages__c' AS col, COUNT(*) AS n_rows, COUNT(total_approved_website_pages__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(total_approved_website_pages__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT total_approved_website_pages__c) AS n_distinct FROM t
UNION ALL SELECT  21 AS pos, 'total_website_pages__c' AS col, COUNT(*) AS n_rows, COUNT(total_website_pages__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(total_website_pages__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT total_website_pages__c) AS n_distinct FROM t
UNION ALL SELECT  22 AS pos, 'description__c' AS col, COUNT(*) AS n_rows, COUNT(description__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(description__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT description__c) AS n_distinct FROM t
UNION ALL SELECT  23 AS pos, 'business_category_identifier__c' AS col, COUNT(*) AS n_rows, COUNT(business_category_identifier__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(business_category_identifier__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT business_category_identifier__c) AS n_distinct FROM t
UNION ALL SELECT  24 AS pos, 'business_entity_identifier__c' AS col, COUNT(*) AS n_rows, COUNT(business_entity_identifier__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(business_entity_identifier__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT business_entity_identifier__c) AS n_distinct FROM t
ORDER BY pos;

-- V1-O6 opportunity_mv, all rows, columns business_origin__c .. opp_lead_status__c
WITH t AS (
    SELECT business_origin__c, document_status_document_issue__c, lob_status_sending__c, lead_type__c, maintenance_status__c, pan_verification_status__c, business_entity_formula__c, sub_category_identifier__c, partner__c, delivery_duration_account__c, device_account__c, lob_status_account__c, legal_name_account__c, merchant_business_type_account__c, monthly_expected_sale_account__c, pan_holder_name_account__c, pan_number_account__c, risk_classification_status_account__c, sap_id_account__c, sales_onboarding_status__c, risk_level__c, authorised_signatory__c, opp_lead_status__c
    FROM salesforce.opportunity_mv
)
          SELECT   1 AS pos, 'business_origin__c' AS col, COUNT(*) AS n_rows, COUNT(business_origin__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(business_origin__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT business_origin__c) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'document_status_document_issue__c' AS col, COUNT(*) AS n_rows, COUNT(document_status_document_issue__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(document_status_document_issue__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT document_status_document_issue__c) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'lob_status_sending__c' AS col, COUNT(*) AS n_rows, COUNT(lob_status_sending__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lob_status_sending__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lob_status_sending__c) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'lead_type__c' AS col, COUNT(*) AS n_rows, COUNT(lead_type__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lead_type__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lead_type__c) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'maintenance_status__c' AS col, COUNT(*) AS n_rows, COUNT(maintenance_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(maintenance_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT maintenance_status__c) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'pan_verification_status__c' AS col, COUNT(*) AS n_rows, COUNT(pan_verification_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pan_verification_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT pan_verification_status__c) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'business_entity_formula__c' AS col, COUNT(*) AS n_rows, COUNT(business_entity_formula__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(business_entity_formula__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT business_entity_formula__c) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'sub_category_identifier__c' AS col, COUNT(*) AS n_rows, COUNT(sub_category_identifier__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(sub_category_identifier__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT sub_category_identifier__c) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'partner__c' AS col, COUNT(*) AS n_rows, COUNT(partner__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(partner__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT partner__c) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'delivery_duration_account__c' AS col, COUNT(*) AS n_rows, COUNT(delivery_duration_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(delivery_duration_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT delivery_duration_account__c) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'device_account__c' AS col, COUNT(*) AS n_rows, COUNT(device_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(device_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT device_account__c) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'lob_status_account__c' AS col, COUNT(*) AS n_rows, COUNT(lob_status_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lob_status_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lob_status_account__c) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'legal_name_account__c' AS col, COUNT(*) AS n_rows, COUNT(legal_name_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(legal_name_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT legal_name_account__c) AS n_distinct FROM t
UNION ALL SELECT  14 AS pos, 'merchant_business_type_account__c' AS col, COUNT(*) AS n_rows, COUNT(merchant_business_type_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(merchant_business_type_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT merchant_business_type_account__c) AS n_distinct FROM t
UNION ALL SELECT  15 AS pos, 'monthly_expected_sale_account__c' AS col, COUNT(*) AS n_rows, COUNT(monthly_expected_sale_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(monthly_expected_sale_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT monthly_expected_sale_account__c) AS n_distinct FROM t
UNION ALL SELECT  16 AS pos, 'pan_holder_name_account__c' AS col, COUNT(*) AS n_rows, COUNT(pan_holder_name_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pan_holder_name_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT pan_holder_name_account__c) AS n_distinct FROM t
UNION ALL SELECT  17 AS pos, 'pan_number_account__c' AS col, COUNT(*) AS n_rows, COUNT(pan_number_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(pan_number_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT pan_number_account__c) AS n_distinct FROM t
UNION ALL SELECT  18 AS pos, 'risk_classification_status_account__c' AS col, COUNT(*) AS n_rows, COUNT(risk_classification_status_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(risk_classification_status_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT risk_classification_status_account__c) AS n_distinct FROM t
UNION ALL SELECT  19 AS pos, 'sap_id_account__c' AS col, COUNT(*) AS n_rows, COUNT(sap_id_account__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(sap_id_account__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT sap_id_account__c) AS n_distinct FROM t
UNION ALL SELECT  20 AS pos, 'sales_onboarding_status__c' AS col, COUNT(*) AS n_rows, COUNT(sales_onboarding_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(sales_onboarding_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT sales_onboarding_status__c) AS n_distinct FROM t
UNION ALL SELECT  21 AS pos, 'risk_level__c' AS col, COUNT(*) AS n_rows, COUNT(risk_level__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(risk_level__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT risk_level__c) AS n_distinct FROM t
UNION ALL SELECT  22 AS pos, 'authorised_signatory__c' AS col, COUNT(*) AS n_rows, COUNT(authorised_signatory__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(authorised_signatory__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT authorised_signatory__c) AS n_distinct FROM t
UNION ALL SELECT  23 AS pos, 'opp_lead_status__c' AS col, COUNT(*) AS n_rows, COUNT(opp_lead_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(opp_lead_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT opp_lead_status__c) AS n_distinct FROM t
ORDER BY pos;

-- V1-R1 risk_status_detail_mv, all 31 columns
WITH t AS (
    SELECT id, ownerid, isdeleted, name, recordtypeid, createddate, createdbyid, lastmodifieddate, lastmodifiedbyid, systemmodstamp, lastactivitydate, comments_by_enforcer__c, current_status__c, enforced_by__c, enforced_date__c, hold_type__c, opportunity__c, release_comment__c, release_date__c, released_by__c, risk_hold_reason_email_content__c, risk_hold_reason__c, legal_name__c, mid__c, send_email__c, email_content_bulk__c, unique_identifier__c, investigation_findings__c, source_for_risk_hold__c, task_status__c, task_close_date__c
    FROM salesforce.risk_status_detail_mv
)
          SELECT   1 AS pos, 'id' AS col, COUNT(*) AS n_rows, COUNT(id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT id) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'ownerid' AS col, COUNT(*) AS n_rows, COUNT(ownerid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(ownerid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT ownerid) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'isdeleted' AS col, COUNT(*) AS n_rows, COUNT(isdeleted) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN isdeleted THEN 'true' WHEN NOT isdeleted THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT isdeleted) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'name' AS col, COUNT(*) AS n_rows, COUNT(name) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(name AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT name) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'recordtypeid' AS col, COUNT(*) AS n_rows, COUNT(recordtypeid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(recordtypeid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT recordtypeid) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'createddate' AS col, COUNT(*) AS n_rows, COUNT(createddate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(createddate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT createddate) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'createdbyid' AS col, COUNT(*) AS n_rows, COUNT(createdbyid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(createdbyid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT createdbyid) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'lastmodifieddate' AS col, COUNT(*) AS n_rows, COUNT(lastmodifieddate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastmodifieddate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastmodifieddate) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'lastmodifiedbyid' AS col, COUNT(*) AS n_rows, COUNT(lastmodifiedbyid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastmodifiedbyid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastmodifiedbyid) AS n_distinct FROM t
UNION ALL SELECT  10 AS pos, 'systemmodstamp' AS col, COUNT(*) AS n_rows, COUNT(systemmodstamp) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(systemmodstamp AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT systemmodstamp) AS n_distinct FROM t
UNION ALL SELECT  11 AS pos, 'lastactivitydate' AS col, COUNT(*) AS n_rows, COUNT(lastactivitydate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(lastactivitydate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT lastactivitydate) AS n_distinct FROM t
UNION ALL SELECT  12 AS pos, 'comments_by_enforcer__c' AS col, COUNT(*) AS n_rows, COUNT(comments_by_enforcer__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(comments_by_enforcer__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT comments_by_enforcer__c) AS n_distinct FROM t
UNION ALL SELECT  13 AS pos, 'current_status__c' AS col, COUNT(*) AS n_rows, COUNT(current_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(current_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT current_status__c) AS n_distinct FROM t
UNION ALL SELECT  14 AS pos, 'enforced_by__c' AS col, COUNT(*) AS n_rows, COUNT(enforced_by__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(enforced_by__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT enforced_by__c) AS n_distinct FROM t
UNION ALL SELECT  15 AS pos, 'enforced_date__c' AS col, COUNT(*) AS n_rows, COUNT(enforced_date__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(enforced_date__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT enforced_date__c) AS n_distinct FROM t
UNION ALL SELECT  16 AS pos, 'hold_type__c' AS col, COUNT(*) AS n_rows, COUNT(hold_type__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(hold_type__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT hold_type__c) AS n_distinct FROM t
UNION ALL SELECT  17 AS pos, 'opportunity__c' AS col, COUNT(*) AS n_rows, COUNT(opportunity__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(opportunity__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT opportunity__c) AS n_distinct FROM t
UNION ALL SELECT  18 AS pos, 'release_comment__c' AS col, COUNT(*) AS n_rows, COUNT(release_comment__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(release_comment__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT release_comment__c) AS n_distinct FROM t
UNION ALL SELECT  19 AS pos, 'release_date__c' AS col, COUNT(*) AS n_rows, COUNT(release_date__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(release_date__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT release_date__c) AS n_distinct FROM t
UNION ALL SELECT  20 AS pos, 'released_by__c' AS col, COUNT(*) AS n_rows, COUNT(released_by__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(released_by__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT released_by__c) AS n_distinct FROM t
UNION ALL SELECT  21 AS pos, 'risk_hold_reason_email_content__c' AS col, COUNT(*) AS n_rows, COUNT(risk_hold_reason_email_content__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(risk_hold_reason_email_content__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT risk_hold_reason_email_content__c) AS n_distinct FROM t
UNION ALL SELECT  22 AS pos, 'risk_hold_reason__c' AS col, COUNT(*) AS n_rows, COUNT(risk_hold_reason__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(risk_hold_reason__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT risk_hold_reason__c) AS n_distinct FROM t
UNION ALL SELECT  23 AS pos, 'legal_name__c' AS col, COUNT(*) AS n_rows, COUNT(legal_name__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(legal_name__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT legal_name__c) AS n_distinct FROM t
UNION ALL SELECT  24 AS pos, 'mid__c' AS col, COUNT(*) AS n_rows, COUNT(mid__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(mid__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT mid__c) AS n_distinct FROM t
UNION ALL SELECT  25 AS pos, 'send_email__c' AS col, COUNT(*) AS n_rows, COUNT(send_email__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(send_email__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT send_email__c) AS n_distinct FROM t
UNION ALL SELECT  26 AS pos, 'email_content_bulk__c' AS col, COUNT(*) AS n_rows, COUNT(email_content_bulk__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(email_content_bulk__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT email_content_bulk__c) AS n_distinct FROM t
UNION ALL SELECT  27 AS pos, 'unique_identifier__c' AS col, COUNT(*) AS n_rows, COUNT(unique_identifier__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(unique_identifier__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT unique_identifier__c) AS n_distinct FROM t
UNION ALL SELECT  28 AS pos, 'investigation_findings__c' AS col, COUNT(*) AS n_rows, COUNT(investigation_findings__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(investigation_findings__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT investigation_findings__c) AS n_distinct FROM t
UNION ALL SELECT  29 AS pos, 'source_for_risk_hold__c' AS col, COUNT(*) AS n_rows, COUNT(source_for_risk_hold__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(source_for_risk_hold__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT source_for_risk_hold__c) AS n_distinct FROM t
UNION ALL SELECT  30 AS pos, 'task_status__c' AS col, COUNT(*) AS n_rows, COUNT(task_status__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(task_status__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT task_status__c) AS n_distinct FROM t
UNION ALL SELECT  31 AS pos, 'task_close_date__c' AS col, COUNT(*) AS n_rows, COUNT(task_close_date__c) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(task_close_date__c AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT task_close_date__c) AS n_distinct FROM t
ORDER BY pos;

-- V1-H1 risk_status_detail_history_mv, all 9 columns
WITH t AS (
    SELECT id, isdeleted, parentid, createdbyid, createddate, field, datatype, oldvalue, newvalue
    FROM salesforce.risk_status_detail_history_mv
)
          SELECT   1 AS pos, 'id' AS col, COUNT(*) AS n_rows, COUNT(id) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(id AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT id) AS n_distinct FROM t
UNION ALL SELECT   2 AS pos, 'isdeleted' AS col, COUNT(*) AS n_rows, COUNT(isdeleted) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(CASE WHEN isdeleted THEN 'true' WHEN NOT isdeleted THEN 'false' END)) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT isdeleted) AS n_distinct FROM t
UNION ALL SELECT   3 AS pos, 'parentid' AS col, COUNT(*) AS n_rows, COUNT(parentid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(parentid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT parentid) AS n_distinct FROM t
UNION ALL SELECT   4 AS pos, 'createdbyid' AS col, COUNT(*) AS n_rows, COUNT(createdbyid) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(createdbyid AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT createdbyid) AS n_distinct FROM t
UNION ALL SELECT   5 AS pos, 'createddate' AS col, COUNT(*) AS n_rows, COUNT(createddate) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(createddate AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT createddate) AS n_distinct FROM t
UNION ALL SELECT   6 AS pos, 'field' AS col, COUNT(*) AS n_rows, COUNT(field) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(field AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT field) AS n_distinct FROM t
UNION ALL SELECT   7 AS pos, 'datatype' AS col, COUNT(*) AS n_rows, COUNT(datatype) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(datatype AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT datatype) AS n_distinct FROM t
UNION ALL SELECT   8 AS pos, 'oldvalue' AS col, COUNT(*) AS n_rows, COUNT(oldvalue) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(oldvalue AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT oldvalue) AS n_distinct FROM t
UNION ALL SELECT   9 AS pos, 'newvalue' AS col, COUNT(*) AS n_rows, COUNT(newvalue) AS n_not_null, SUM(CASE WHEN TRIM(LOWER(LEFT(CAST(newvalue AS VARCHAR(500)), 50))) IN ('', 'na', 'n/a', 'null', 'none', '-') THEN 1 ELSE 0 END) AS n_blank_or_na, COUNT(DISTINCT newvalue) AS n_distinct FROM t
ORDER BY pos;


/* =====================================================================
   PART V2: VALUE LISTS FOR CATEGORICAL COLUMNS (one row per column)
   n_distinct = number of different values (values cut to 40 characters).
   ===================================================================== */

-- V2-T1 transactions, 1 day: source, action, mode, city, state, country, card_issuing_bank, card_scheme, card_type, card_program
WITH t AS (
    SELECT source, action, mode, city, state, country, card_issuing_bank, card_scheme, card_type, card_program
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
),
v AS (
              SELECT  1 AS pos, 'source' AS col, COALESCE(LEFT(CAST(source AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'action' AS col, COALESCE(LEFT(CAST(action AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'mode' AS col, COALESCE(LEFT(CAST(mode AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'city' AS col, COALESCE(LEFT(CAST(city AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'state' AS col, COALESCE(LEFT(CAST(state AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'country' AS col, COALESCE(LEFT(CAST(country AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'card_issuing_bank' AS col, COALESCE(LEFT(CAST(card_issuing_bank AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'card_scheme' AS col, COALESCE(LEFT(CAST(card_scheme AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'card_type' AS col, COALESCE(LEFT(CAST(card_type AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'card_program' AS col, COALESCE(LEFT(CAST(card_program AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-T2 transactions, 1 day: bank_name, ibibo_code, currency_code, is_emi_eligible_bin, is_authorized_by_bank, is_atmpin_card, is_onusotp, payment_gateway_id, pgname, pgname_final
WITH t AS (
    SELECT bank_name, ibibo_code, currency_code, is_emi_eligible_bin, is_authorized_by_bank, is_atmpin_card, is_onusotp, payment_gateway_id, pgname, pgname_final
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
),
v AS (
              SELECT  1 AS pos, 'bank_name' AS col, COALESCE(LEFT(CAST(bank_name AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'ibibo_code' AS col, COALESCE(LEFT(CAST(ibibo_code AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'currency_code' AS col, COALESCE(LEFT(CAST(currency_code AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'is_emi_eligible_bin' AS col, COALESCE(LEFT(CAST(is_emi_eligible_bin AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'is_authorized_by_bank' AS col, COALESCE(LEFT(CAST(is_authorized_by_bank AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'is_atmpin_card' AS col, COALESCE(LEFT(CAST(is_atmpin_card AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'is_onusotp' AS col, COALESCE(LEFT(CAST(is_onusotp AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'payment_gateway_id' AS col, COALESCE(LEFT(CAST(payment_gateway_id AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'pgname' AS col, COALESCE(LEFT(CAST(pgname AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'pgname_final' AS col, COALESCE(LEFT(CAST(pgname_final AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-T3 transactions, 1 day: status_code, txn_type, pg_response, is_filterlog, is_invoice, payment_source, payment_flow, riskaction, amount_exclusion_flag, is_filter_card
WITH t AS (
    SELECT status_code, txn_type, pg_response, is_filterlog, is_invoice, payment_source, payment_flow, riskaction, amount_exclusion_flag, is_filter_card
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
),
v AS (
              SELECT  1 AS pos, 'status_code' AS col, COALESCE(LEFT(CAST(status_code AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'txn_type' AS col, COALESCE(LEFT(CAST(txn_type AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'pg_response' AS col, COALESCE(LEFT(CAST(pg_response AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'is_filterlog' AS col, COALESCE(LEFT(CAST(is_filterlog AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'is_invoice' AS col, COALESCE(LEFT(CAST(is_invoice AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'payment_source' AS col, COALESCE(LEFT(CAST(payment_source AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'payment_flow' AS col, COALESCE(LEFT(CAST(payment_flow AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'riskaction' AS col, COALESCE(LEFT(CAST(riskaction AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'amount_exclusion_flag' AS col, COALESCE(LEFT(CAST(amount_exclusion_flag AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'is_filter_card' AS col, COALESCE(LEFT(CAST(is_filter_card AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-T4 transactions, 1 day: is_ol_txn, is_mcp, is_enach_recurring, is_enach_consent, is_zion, dcc_flag, payment_merchant_type, purchase_from, plan_description, plan_name
WITH t AS (
    SELECT is_ol_txn, is_mcp, is_enach_recurring, is_enach_consent, is_zion, dcc_flag, payment_merchant_type, purchase_from, plan_description, plan_name
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
),
v AS (
              SELECT  1 AS pos, 'is_ol_txn' AS col, COALESCE(LEFT(CAST(is_ol_txn AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'is_mcp' AS col, COALESCE(LEFT(CAST(is_mcp AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'is_enach_recurring' AS col, COALESCE(LEFT(CAST(is_enach_recurring AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'is_enach_consent' AS col, COALESCE(LEFT(CAST(is_enach_consent AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'is_zion' AS col, COALESCE(LEFT(CAST(is_zion AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'dcc_flag' AS col, COALESCE(LEFT(CAST(dcc_flag AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'payment_merchant_type' AS col, COALESCE(LEFT(CAST(payment_merchant_type AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'purchase_from' AS col, COALESCE(LEFT(CAST(purchase_from AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'plan_description' AS col, COALESCE(LEFT(CAST(plan_description AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'plan_name' AS col, COALESCE(LEFT(CAST(plan_name AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-T5 transactions, 1 day: soft_delete, test_transaction, device_brand, device_family, device_model, os_family, os_major, os_minor, os_patch, os_patch_minor
WITH t AS (
    SELECT soft_delete, test_transaction, device_brand, device_family, device_model, os_family, os_major, os_minor, os_patch, os_patch_minor
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
),
v AS (
              SELECT  1 AS pos, 'soft_delete' AS col, COALESCE(LEFT(CAST(soft_delete AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'test_transaction' AS col, COALESCE(LEFT(CAST(test_transaction AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'device_brand' AS col, COALESCE(LEFT(CAST(device_brand AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'device_family' AS col, COALESCE(LEFT(CAST(device_family AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'device_model' AS col, COALESCE(LEFT(CAST(device_model AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'os_family' AS col, COALESCE(LEFT(CAST(os_family AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'os_major' AS col, COALESCE(LEFT(CAST(os_major AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'os_minor' AS col, COALESCE(LEFT(CAST(os_minor AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'os_patch' AS col, COALESCE(LEFT(CAST(os_patch AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'os_patch_minor' AS col, COALESCE(LEFT(CAST(os_patch_minor AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-T6 transactions, 1 day: browser_family, browser_major, browser_minor, browser_patch, is_token, storecard_type
WITH t AS (
    SELECT browser_family, browser_major, browser_minor, browser_patch, is_token, storecard_type
    FROM consolidated_db.transactions
    WHERE created_time_id = 20261209
),
v AS (
              SELECT  1 AS pos, 'browser_family' AS col, COALESCE(LEFT(CAST(browser_family AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'browser_major' AS col, COALESCE(LEFT(CAST(browser_major AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'browser_minor' AS col, COALESCE(LEFT(CAST(browser_minor AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'browser_patch' AS col, COALESCE(LEFT(CAST(browser_patch AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'is_token' AS col, COALESCE(LEFT(CAST(is_token AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'storecard_type' AS col, COALESCE(LEFT(CAST(storecard_type AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-O1 opportunity_mv: isdeleted, recordtypeid, isprivate, stagename, probability, type, leadsource, isclosed, iswon, forecastcategory, forecastcategoryname, hasopportunitylineitem, fiscalquarter
WITH t AS (
    SELECT isdeleted, recordtypeid, isprivate, stagename, probability, type, leadsource, isclosed, iswon, forecastcategory, forecastcategoryname, hasopportunitylineitem, fiscalquarter
    FROM salesforce.opportunity_mv
),
v AS (
              SELECT  1 AS pos, 'isdeleted' AS col, COALESCE(CASE WHEN isdeleted THEN 'true' WHEN NOT isdeleted THEN 'false' END, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'recordtypeid' AS col, COALESCE(LEFT(CAST(recordtypeid AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'isprivate' AS col, COALESCE(CASE WHEN isprivate THEN 'true' WHEN NOT isprivate THEN 'false' END, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'stagename' AS col, COALESCE(LEFT(CAST(stagename AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'probability' AS col, COALESCE(LEFT(CAST(probability AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'type' AS col, COALESCE(LEFT(CAST(type AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'leadsource' AS col, COALESCE(LEFT(CAST(leadsource AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'isclosed' AS col, COALESCE(CASE WHEN isclosed THEN 'true' WHEN NOT isclosed THEN 'false' END, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'iswon' AS col, COALESCE(CASE WHEN iswon THEN 'true' WHEN NOT iswon THEN 'false' END, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'forecastcategory' AS col, COALESCE(LEFT(CAST(forecastcategory AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 11 AS pos, 'forecastcategoryname' AS col, COALESCE(LEFT(CAST(forecastcategoryname AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 12 AS pos, 'hasopportunitylineitem' AS col, COALESCE(CASE WHEN hasopportunitylineitem THEN 'true' WHEN NOT hasopportunitylineitem THEN 'false' END, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 13 AS pos, 'fiscalquarter' AS col, COALESCE(LEFT(CAST(fiscalquarter AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-O2 opportunity_mv: fiscalyear, hasopenactivity, hasoverduetask, activation_status_onboarding__c, activation_status__c, active__c, bank_verification_status__c, campaign_medium__c, campaign_name__c, campaign_source__c, campaign_term__c, credit_underwriting_status__c, enable_mcp__c
WITH t AS (
    SELECT fiscalyear, hasopenactivity, hasoverduetask, activation_status_onboarding__c, activation_status__c, active__c, bank_verification_status__c, campaign_medium__c, campaign_name__c, campaign_source__c, campaign_term__c, credit_underwriting_status__c, enable_mcp__c
    FROM salesforce.opportunity_mv
),
v AS (
              SELECT  1 AS pos, 'fiscalyear' AS col, COALESCE(LEFT(CAST(fiscalyear AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'hasopenactivity' AS col, COALESCE(CASE WHEN hasopenactivity THEN 'true' WHEN NOT hasopenactivity THEN 'false' END, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'hasoverduetask' AS col, COALESCE(CASE WHEN hasoverduetask THEN 'true' WHEN NOT hasoverduetask THEN 'false' END, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'activation_status_onboarding__c' AS col, COALESCE(LEFT(CAST(activation_status_onboarding__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'activation_status__c' AS col, COALESCE(LEFT(CAST(activation_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'active__c' AS col, COALESCE(LEFT(CAST(active__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'bank_verification_status__c' AS col, COALESCE(LEFT(CAST(bank_verification_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'campaign_medium__c' AS col, COALESCE(LEFT(CAST(campaign_medium__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'campaign_name__c' AS col, COALESCE(LEFT(CAST(campaign_name__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'campaign_source__c' AS col, COALESCE(LEFT(CAST(campaign_source__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 11 AS pos, 'campaign_term__c' AS col, COALESCE(LEFT(CAST(campaign_term__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 12 AS pos, 'credit_underwriting_status__c' AS col, COALESCE(LEFT(CAST(credit_underwriting_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 13 AS pos, 'enable_mcp__c' AS col, COALESCE(LEFT(CAST(enable_mcp__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-O3 opportunity_mv: fee_model__c, integration_type__c, mat_status__c, mcc_code__c, merchant_platform__c, partner_source__c, new_merchant_business_type_requested__c, platform_new__c, pricing_negotiation_status__c, productlabel__c, product_name__c, product__c, profile_verification_status__c
WITH t AS (
    SELECT fee_model__c, integration_type__c, mat_status__c, mcc_code__c, merchant_platform__c, partner_source__c, new_merchant_business_type_requested__c, platform_new__c, pricing_negotiation_status__c, productlabel__c, product_name__c, product__c, profile_verification_status__c
    FROM salesforce.opportunity_mv
),
v AS (
              SELECT  1 AS pos, 'fee_model__c' AS col, COALESCE(LEFT(CAST(fee_model__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'integration_type__c' AS col, COALESCE(LEFT(CAST(integration_type__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'mat_status__c' AS col, COALESCE(LEFT(CAST(mat_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'mcc_code__c' AS col, COALESCE(LEFT(CAST(mcc_code__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'merchant_platform__c' AS col, COALESCE(LEFT(CAST(merchant_platform__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'partner_source__c' AS col, COALESCE(LEFT(CAST(partner_source__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'new_merchant_business_type_requested__c' AS col, COALESCE(LEFT(CAST(new_merchant_business_type_requested__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'platform_new__c' AS col, COALESCE(LEFT(CAST(platform_new__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'pricing_negotiation_status__c' AS col, COALESCE(LEFT(CAST(pricing_negotiation_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'productlabel__c' AS col, COALESCE(LEFT(CAST(productlabel__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 11 AS pos, 'product_name__c' AS col, COALESCE(LEFT(CAST(product_name__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 12 AS pos, 'product__c' AS col, COALESCE(LEFT(CAST(product__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 13 AS pos, 'profile_verification_status__c' AS col, COALESCE(LEFT(CAST(profile_verification_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-O4 opportunity_mv: quality_score__c, risk_hold_reason__c, risk_unhold_reason__c, eligible_for_dlcm__c, settlement_currency__c, settlement_status__c, merchant_affordability_frequency__c, on_ob_hold__c, need_to_be_evaluated__c, sub_source__c, vertical__c, website_remarks__c, website_status__c
WITH t AS (
    SELECT quality_score__c, risk_hold_reason__c, risk_unhold_reason__c, eligible_for_dlcm__c, settlement_currency__c, settlement_status__c, merchant_affordability_frequency__c, on_ob_hold__c, need_to_be_evaluated__c, sub_source__c, vertical__c, website_remarks__c, website_status__c
    FROM salesforce.opportunity_mv
),
v AS (
              SELECT  1 AS pos, 'quality_score__c' AS col, COALESCE(LEFT(CAST(quality_score__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'risk_hold_reason__c' AS col, COALESCE(LEFT(CAST(risk_hold_reason__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'risk_unhold_reason__c' AS col, COALESCE(LEFT(CAST(risk_unhold_reason__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'eligible_for_dlcm__c' AS col, COALESCE(LEFT(CAST(eligible_for_dlcm__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'settlement_currency__c' AS col, COALESCE(LEFT(CAST(settlement_currency__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'settlement_status__c' AS col, COALESCE(LEFT(CAST(settlement_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'merchant_affordability_frequency__c' AS col, COALESCE(LEFT(CAST(merchant_affordability_frequency__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'on_ob_hold__c' AS col, COALESCE(LEFT(CAST(on_ob_hold__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'need_to_be_evaluated__c' AS col, COALESCE(LEFT(CAST(need_to_be_evaluated__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'sub_source__c' AS col, COALESCE(LEFT(CAST(sub_source__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 11 AS pos, 'vertical__c' AS col, COALESCE(LEFT(CAST(vertical__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 12 AS pos, 'website_remarks__c' AS col, COALESCE(LEFT(CAST(website_remarks__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 13 AS pos, 'website_status__c' AS col, COALESCE(LEFT(CAST(website_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-O5 opportunity_mv: website_version__c, isconverted__c, rate_merchant_affordability__c, total_approved_website_pages__c, total_website_pages__c, business_category_identifier__c, business_entity_identifier__c, business_origin__c, document_status_document_issue__c, lob_status_sending__c, lead_type__c, maintenance_status__c, pan_verification_status__c
WITH t AS (
    SELECT website_version__c, isconverted__c, rate_merchant_affordability__c, total_approved_website_pages__c, total_website_pages__c, business_category_identifier__c, business_entity_identifier__c, business_origin__c, document_status_document_issue__c, lob_status_sending__c, lead_type__c, maintenance_status__c, pan_verification_status__c
    FROM salesforce.opportunity_mv
),
v AS (
              SELECT  1 AS pos, 'website_version__c' AS col, COALESCE(LEFT(CAST(website_version__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'isconverted__c' AS col, COALESCE(LEFT(CAST(isconverted__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'rate_merchant_affordability__c' AS col, COALESCE(LEFT(CAST(rate_merchant_affordability__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'total_approved_website_pages__c' AS col, COALESCE(LEFT(CAST(total_approved_website_pages__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'total_website_pages__c' AS col, COALESCE(LEFT(CAST(total_website_pages__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'business_category_identifier__c' AS col, COALESCE(LEFT(CAST(business_category_identifier__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'business_entity_identifier__c' AS col, COALESCE(LEFT(CAST(business_entity_identifier__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'business_origin__c' AS col, COALESCE(LEFT(CAST(business_origin__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'document_status_document_issue__c' AS col, COALESCE(LEFT(CAST(document_status_document_issue__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'lob_status_sending__c' AS col, COALESCE(LEFT(CAST(lob_status_sending__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 11 AS pos, 'lead_type__c' AS col, COALESCE(LEFT(CAST(lead_type__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 12 AS pos, 'maintenance_status__c' AS col, COALESCE(LEFT(CAST(maintenance_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 13 AS pos, 'pan_verification_status__c' AS col, COALESCE(LEFT(CAST(pan_verification_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-O6 opportunity_mv: business_entity_formula__c, sub_category_identifier__c, delivery_duration_account__c, device_account__c, lob_status_account__c, merchant_business_type_account__c, monthly_expected_sale_account__c, risk_classification_status_account__c, sales_onboarding_status__c, risk_level__c, opp_lead_status__c
WITH t AS (
    SELECT business_entity_formula__c, sub_category_identifier__c, delivery_duration_account__c, device_account__c, lob_status_account__c, merchant_business_type_account__c, monthly_expected_sale_account__c, risk_classification_status_account__c, sales_onboarding_status__c, risk_level__c, opp_lead_status__c
    FROM salesforce.opportunity_mv
),
v AS (
              SELECT  1 AS pos, 'business_entity_formula__c' AS col, COALESCE(LEFT(CAST(business_entity_formula__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'sub_category_identifier__c' AS col, COALESCE(LEFT(CAST(sub_category_identifier__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'delivery_duration_account__c' AS col, COALESCE(LEFT(CAST(delivery_duration_account__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'device_account__c' AS col, COALESCE(LEFT(CAST(device_account__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'lob_status_account__c' AS col, COALESCE(LEFT(CAST(lob_status_account__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'merchant_business_type_account__c' AS col, COALESCE(LEFT(CAST(merchant_business_type_account__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'monthly_expected_sale_account__c' AS col, COALESCE(LEFT(CAST(monthly_expected_sale_account__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'risk_classification_status_account__c' AS col, COALESCE(LEFT(CAST(risk_classification_status_account__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'sales_onboarding_status__c' AS col, COALESCE(LEFT(CAST(sales_onboarding_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 10 AS pos, 'risk_level__c' AS col, COALESCE(LEFT(CAST(risk_level__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT 11 AS pos, 'opp_lead_status__c' AS col, COALESCE(LEFT(CAST(opp_lead_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 12 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-R1 risk_status_detail_mv: isdeleted, recordtypeid, current_status__c, hold_type__c, risk_hold_reason__c, send_email__c, source_for_risk_hold__c, task_status__c, release_comment__c
WITH t AS (
    SELECT isdeleted, recordtypeid, current_status__c, hold_type__c, risk_hold_reason__c, send_email__c, source_for_risk_hold__c, task_status__c, release_comment__c
    FROM salesforce.risk_status_detail_mv
),
v AS (
              SELECT  1 AS pos, 'isdeleted' AS col, COALESCE(CASE WHEN isdeleted THEN 'true' WHEN NOT isdeleted THEN 'false' END, '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  2 AS pos, 'recordtypeid' AS col, COALESCE(LEFT(CAST(recordtypeid AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  3 AS pos, 'current_status__c' AS col, COALESCE(LEFT(CAST(current_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  4 AS pos, 'hold_type__c' AS col, COALESCE(LEFT(CAST(hold_type__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  5 AS pos, 'risk_hold_reason__c' AS col, COALESCE(LEFT(CAST(risk_hold_reason__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  6 AS pos, 'send_email__c' AS col, COALESCE(LEFT(CAST(send_email__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  7 AS pos, 'source_for_risk_hold__c' AS col, COALESCE(LEFT(CAST(source_for_risk_hold__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  8 AS pos, 'task_status__c' AS col, COALESCE(LEFT(CAST(task_status__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
    UNION ALL SELECT  9 AS pos, 'release_comment__c' AS col, COALESCE(LEFT(CAST(release_comment__c AS VARCHAR(500)), 40), '<NULL>') AS val, COUNT(*) AS n FROM t GROUP BY 3
),
r AS (
    SELECT pos, col, val, n,
           ROUND(100.0 * n / SUM(n) OVER (PARTITION BY col), 1) AS pct,
           ROW_NUMBER() OVER (PARTITION BY col ORDER BY n DESC) AS rk,
           COUNT(*)     OVER (PARTITION BY col) AS n_distinct
    FROM v
)
SELECT pos, col, MAX(n_distinct) AS n_distinct,
       LISTAGG(CASE WHEN rk <= 20 THEN val || ' (' || CAST(pct AS VARCHAR(10)) || '%)' END, ' | ')
           WITHIN GROUP (ORDER BY n DESC) AS top_values
FROM r
GROUP BY pos, col
ORDER BY pos;

-- V2-H1 History table: values per tracked field (fields with 30 or fewer distinct values only)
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
