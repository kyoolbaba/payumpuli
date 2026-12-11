# PayU Merchant Fraud: Working Context

The one-page brief to read before any work: what we are building, what data we have, how tables join, and how the target is defined. For who-said-what see `convo.md`; for tagged decisions and open questions see `PROJECT_LOG.md`.
Last updated: 2026-12-11.

---

## 1. Project in one paragraph
PayU (Kashish = sponsor, Rahul = risk, Nikhil = SPOC and data owner) wants two merchant-level models, **completed by end of February 2027** with CEO visibility:
1. **B-Score:** P(merchant becomes risky in the next X transactions or Y days, whichever comes first). It will be used to tier the 35–40 fraud rules and to manage merchant transaction limits, much like a credit-card behaviour score.
2. **Suspicious Activity Detection:** a periodic review every X transactions or Y days that checks known patterns, self-deviation and peer-deviation. The B-Score feeds into it.

The plan is a supervised model first: one overall model, validated on every segment, with custom models only where it fails. SHAP reason codes give a typology. Label-quality (false-positive) analysis is of high interest. Unsupervised overlap analysis is low priority and comes at the end.

People on our side: the user, Pragati Sangal, Yazdan. PayU contacts: Nikhil (data), Mahi (did the earlier vintage analysis), Rahul, Kashish. A weekly call is planned for Tuesdays.

---

## 2. Data inventory (4 tables, shared by Nikhil on 2026-12-10)

| # | Table | Grain [inferred from samples] | Role |
|---|---|---|---|
| T1 | `consolidated_db.transactions` | 1 row per transaction attempt | Transactions, customer, instrument, device, integration flow |
| T2 | `salesforce.opportunity_mv` | 1 row per Salesforce opportunity (≈ merchant / product account) | Merchant master: MCC, category, channel, entity, current settlement status, hold reasons |
| T3 | `salesforce.risk_status_detail_mv` | 1 row per (merchant opportunity × hold type) | Hold records: type, current status, reason, enforce/release dates |
| T4 | `salesforce.risk_status_detail_history_mv` | 1 row per field change on a T3 record | Audit trail of hold/release transitions (Salesforce field history) |

There is no formal data dictionary. Nikhil has a partial personal one that he promised to share. The column lists below were read from the sample screenshots (`transaction_data.pdf`, `opportunity_mv.pdf`, `risk_status_detail.pdf`, `risk_status_detail_history.pdf`; clearer rescans were checked on 2026-12-11). Spellings may be slightly off, so verify against `information_schema` once we have access.

**Column inventory:** `PayU_Table_Column_Inventory.xlsx` is the reference list, with one sheet per table in source order: transactions 97, opportunity_mv 143, risk_status_detail_mv 31, risk_status_detail_history_mv 9. Salesforce custom fields end in **`__c`** (double underscore), as in Nikhil's SQL. Open points: #72 in opportunity_mv is `mat_status__c` in the inventory but reads like `maf_status__c` in the scan; T4 samples only show `field='created'` rows, so no real hold/release transition is visible yet.

Excel turned long IDs into scientific notation (`s_no`, `id`, `upi_handle`, `pipeline_processed_on` show as 2.0211E+14 and similar), so the sample ID values are unusable. Ask for CSV or SQL output if we need sample values.

### T1 `consolidated_db.transactions` (97 visible columns)
- **Keys and time:** `s_no`, `id`, `source` (e.g. PAYU), `merchant_id`, `merchant_txn_id`, `created_timestamp`, `updated_timestamp`, `created_time_id` (yyyymmdd int), `pipeline_processed_on`, `lastupdated_at`, `soft_delete`, `soft_delete_marked_on`, `test_transaction`
- **Merchant:** `merchant_name`, `merchant_name_clean`, `payment_merchant_type`
- **Amount and outcome:** `amount`, `currency_code`, `action` (capture / auth / failed), `status_code` (e.g. 100, 101), `txn_type` (sale), `pg_response`, `source_specific_message` (SUCCESS / "User interrupted by …"), `riskaction` (e.g. risk_accept), `amount_exclusion_flag`, `dcc_flag`
- **Payment mode and instrument:** `mode` (cc / dc / nb / UPI…), `card_no` (masked), `card_hashed`, `name_on_card`, `card_issuing_bank`, `card_scheme`, `card_type` (domestic…), `card_program`, `bank_name`, `ibibo_code`, `upi_handle`, `upi_handle_2`, `is_emi_eligible_bin`, `is_authorized_by_bank`, `is_atmpin_card`, `is_onusotp`, `is_token`, `network_token`, `par`, `storecard_type`, `bank_card_id`
- **Gateway:** `payment_gateway_id`, `pgname`, `pgname_final`, `payment_source` (payu…)
- **Integration:** **`payment_flow`** ("seamless - browser" / "non-seamless"), a likely answer to the seamless vs non-seamless question; `page`, `purchase_from`
- **Customer identity:** `first_name`, `last_name`, `email`, `email2`, `email_clean`, `phone`, `phone2`, `phone_clean`, `phone_clean_from_upi_handle` (placeholder values such as `9999999999` and `na` are common)
- **Customer geography:** `address`, `city`, `state`, `country`, `zip`, `ip` (IP is unreliable, per Nikhil)
- **Device and browser:** `cookie_id`, `user_agent`, `device_info`, `device_brand`, `device_family`, `device_model`, `os_family`, `os_major`, `os_minor`, `os_patch`, `os_patch_minor`, `browser_family`, `browser_major`, `browser_minor`, `browser_patch`, `req_tracker`
- **Product and flags:** `product_info`, `plan_name`, `plan_description`, `is_filterlog`, `is_invoice`, `is_filter_card`, `is_ol_txn`, `is_mcp`, `is_enach_recurring`, `is_enach_consent`, `is_zion`, `zion_subscription_id`
- The sample rows date from **2015-01-01**, so history may go back to 2015. Confirm the depth and volume.
- ⚠ Contains customer PII (names, emails, phones). Keep it inside PayU's environment and never copy raw values into our docs.

### T2 `salesforce.opportunity_mv` (143 columns; Salesforce Opportunity)
- **IDs:** `id` (006…), `accountid`, `name` (holds the merchant id, e.g. 7xxxxxx), `merchant_id__c`, `prod_mid__c`, `prod_merchant_id__c`, `merchant_sub_id__c`, `parent_opportunity__c`, `sap_id__c`, `identifier__c`, `partner_uuid__c`, `mos_lead_id__c`
- **Dates:** `createddate`, `closedate`, `lead_created_date__c`, `laststagechangedate`, `lastmodifieddate`, `settlement_date__c`
- **Stage:** `stagename` (Pre-Risk, Pricing & Negotiation…), `isclosed`, `iswon`, `forecastcategory`, `activation_status__c`, `activation_status_onboarding__c`, `active__c`, `sales_onboarding_status__c`, `opp_lead_status__c`, `mat_status__c` (scan read `maf_…`; check)
- **Acquisition channel:** `leadsource` (Partner / Organic), `partner_source__c`, `partner_id__c`, `partner__c`, `partneraccountid`, `sub_source__c` (WebsiteSignUp / Others), `campaign_*_c`, `lead_type__c`, `business_origin__c` (PayUmoney / PayUnow…)
- **Business and peer-group attributes:** **`mcc_code__c`**, `business_category_identifier__c`, `sub_category_identifier__c`, `vertical__c` (SMB…), `merchant_business_type_account__c` (LongTail…), `new_merchant_business_type_requested__c`, `business_entity_formula__c` (Private Limited / Individual), `business_entity_identifier__c`, `monthly_expected_sale_account__c`, `product__c`, `product_name__c`, `productlabel__c`, `platform_new__c`, `merchant_platform__c`, `fee_model__c`
- **Integration:** **`integration_type__c`** (ThirdParty / Tools…), `integrationinfo__c`, `device_account__c` (Desktop / Other). Check how these relate to `transactions.payment_flow`.
- **Risk and status:** **`settlement_status__c`** (current status; values include 'Thirdparty Hold' and, per Nikhil, 'risk hold'), **`risk_hold_reason__c`**, `risk_unhold_reason__c`, `ob_hold_reason_email_content__c` (onboarding hold), `on_ob_hold__c`, `risk_level__c` (High-Auto Approved / Medium…), `risk_classification_status_account__c`, `credit_underwriting_status__c`, `quality_score__c`, `merchant_affordability_frequency__c`, `rate_merchant_affordability__c`, `need_to_be_evaluated__c`, `eligible_for_dlcm__c`
- **KYC and website:** `pan_verification_status__c`, `bank_verification_status__c`, `profile_verification_status__c`, `gst_number__c`, `pan_number_account__c`, `document_status_document_issue__c`, `website__c`, `website_status__c` (Website OK / Not Applicable), `website_remarks__c`, `total_website_pages__c`, `total_approved_website_pages__c`, `android_url__c`, `ios_url__c`
- ⚠ Contains merchant contact PII (email, mobile, PAN, owner names).

### T3 `salesforce.risk_status_detail_mv` (31 columns)
`id` (a3f…), `ownerid`, `isdeleted`, `name` (running number), `recordtypeid`, `createddate`, `createdbyid`, `lastmodifieddate`, `lastmodifiedbyid`, `systemmodstamp`, `lastactivitydate`, `comments_by_enforcer__c`, **`current_status__c`** (On Hold / Not On Hold), `enforced_by__c`, **`enforced_date__c`**, **`hold_type__c`** (**Post Hold / OB Hold / Pre Hold**), **`opportunity__c`** (→ T2.id), `release_comment__c`, **`release_date__c`**, `released_by__c`, `risk_hold_reason_email_content__c`, **`risk_hold_reason__c`** (e.g. "Website not live", "PR 1 – Website incomplete"), `legal_name__c`, **`mid__c`** (merchant id), `send_email__c`, `email_content_bulk__c`, `unique_identifier__c` (= `<hold type>@@<opportunity id>`), `investigation_findings__c`, `source_for_risk_hold__c`, `task_status__c`, `task_close_date__c`
- In the sample, one merchant has 3 rows, one per hold type. Pre Hold = On Hold with reason "Website not live", while Post Hold and OB Hold = Not On Hold.
- [inferred] Pre Hold = before go-live, OB Hold = onboarding, **Post Hold = after go-live (transacting merchant)**. The Post Hold type is the one relevant to the B-Score. Confirm with Nikhil.

### T4 `salesforce.risk_status_detail_history_mv` (9 columns)
`id` (017…), `isdeleted`, **`parentid`** (→ T3.id), `createdbyid`, **`createddate`** (change timestamp), **`field`** ('created', 'Current_Status__c', …), `datatype`, **`oldvalue`**, **`newvalue`**
- Every sample row has `createddate` = 2023-04-23 18:03 and field = 'created', which looks like a bulk load. **Hold history may only start in April 2023.** Earlier holds may exist only through T3's `enforced_date__c`/`release_date__c` or not at all. Verify.

### Join map
```
transactions.merchant_id ──(= mid)── risk_status_detail_mv.mid__c
        │                                   │  id
        │                                   └── risk_status_detail_history_mv.parentid
        │                                   opportunity__c
        └──(= mid)── opportunity_mv.{merchant_id__c | prod_mid__c | name} ── opportunity_mv.id
```
**[OPEN]** Which T2 column equals `transactions.merchant_id`? The candidates are `merchant_id__c`, `prod_mid__c` and `name`. T2 can also hold several opportunities per merchant (products, parent_opportunity__c), so deduplicate to one row per MID.

---

## 3. Target definition (current understanding)

- PayU has **no soft/hard fraud split, no typology, and no confirmed-fraud flag** in these tables. The label is "risky vs non-risky", based on risk holds.
- Reasons are free text, generic and often blank. Some hold reasons (e.g. website not live or incomplete) mean "cannot validate the merchant", **not fraud**.
- GST and law-enforcement confirmed-fraud cases: the source is unknown; Nikhil to check.
- **PayU's earlier onboarding-model label:** the merchant went on hold **within 3 months of onboarding** and **stayed on hold ≥ 1 month** (the risk team often holds a merchant, asks for documents, and releases it once satisfied).
- **Nikhil's SQL (C2 in convo.md):** from T3 ⋈ T4 where `hold_type = 'Post Hold'` and `field = 'Current_Status__c'`, take each `Not On Hold → On Hold` transition. `hold_end` = the next status change. `held_for_30_days = 1` if `hold_end` IS NULL (still on hold) or the duration ≥ 30 days.
- "It's your call" what the final target is.

**Our working proposal for the B-Score target (to validate):**
- Event = a Post Hold that starts in the performance window and lasts ≥ 30 days (or is still open and ≥ 30 days old at data cut-off).
- Issues to handle:
  - **Right-censoring:** in the SQL, a hold opened < 30 days before the data cut-off counts as 1. Require `cut_off − hold_start ≥ 30` days.
  - **Point in time:** use `hold_start_date` as the event date. Features must use only transactions before the snapshot. Drop or flag merchants already on hold at the snapshot.
  - Use **reason-based exclusions** (website/KYC-only holds) for the label-quality analysis.
  - Repeated holds per merchant: count the first qualifying hold in the window.
  - Holds before April 2023 may be missing from T4 (see T4 note).

---

## 4. Segment dimensions → source
| Dimension | Source |
|---|---|
| Vintage / new vs mature | T1 (first transaction date) or T2 `createddate`/`activation`; Mahi's earlier vintage analysis |
| Activity (active/inactive), volume | T1 |
| MCC / line of business / category | T2 `mcc_code__c`, `business_category_identifier__c`, `sub_category_identifier__c`, `vertical__c` |
| Integration (seamless vs non-seamless) | T1 `payment_flow`; T2 `integration_type__c` |
| Acquisition channel (organic / partner / enterprise) | T2 `leadsource`, `partner_source__c`, `sub_source__c`, `business_origin__c` |
| Customer-data richness | T1 coverage of email/phone/card/UPI (ignoring placeholders) |
| Entity type | T2 `business_entity_formula__c` |

---

## 4c. Query rules for the big tables (Akshat, S3)
- Never `SELECT *` (transactions has 200+ columns); read about 10 columns or fewer.
- Always filter on date (`created_time_id`, assumed YYYYMMDD int; check with Q-A5). Use windows of 6 months or less, and data from 2024 onward unless needed.
- Keep each query under 30 min (`SET statement_timeout TO 1800000`). Split the window if a query is cancelled.
- Pattern: build the merchant × month summary `mm` once in chunks, plus `hold_ep` from the hold tables. All later analysis reads those.
- No data dictionary exists; Nikhil may have a personal one.

## 5. Immediate to-dos
1. Get access to all 4 tables and profile them: row counts, date ranges, null rates, distinct values of `settlement_status__c`, `hold_type__c`, `current_status__c`, `risk_hold_reason__c`, and the values of `field` in T4.
2. Settle the MID join key between T1, T2 and T3.
3. Rebuild Nikhil's hold logic and get the hold-start distribution by month and the ≥ 30-day share. Base rate = the share of active merchants with a qualifying Post Hold.
4. Ask Nikhil for: the full SQL, his personal data dictionary, the source of confirmed-fraud (GST/LEA) cases, the meaning of each hold type, the start date of the hold history, and the 2 existing anomaly-score tables.
5. Contact Mahi for the vintage analysis.
6. Ask for any other tables Nikhil promised (2–3 more).
