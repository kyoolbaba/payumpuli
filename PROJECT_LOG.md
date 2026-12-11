# PayU Merchant Fraud Detection — Project Log

Running record of requirements, decisions, hypotheses, open questions and experiments.
Tags: **[CONFIRMED]** stated by PayU stakeholders · **[PROPOSED]** our plan, not objected to · **[ASSUMPTION]** our inference, needs verification · **[OPEN]** unresolved.

Sources:
- S1: Kick-off meeting transcript, 2026-12-03 (`Payu marchants fraud_261203_110900.txt`). Auto-transcribed; names and numbers are garbled in places.
- S2: Data walkthrough with Nikhil, 2026-12-10 (`Payufirst discuss_261210_171016.txt`), plus Pragati's Teams note (C1) and Nikhil's SQL snippet (C2), both as images. Sample column screenshots for the 4 tables are in the PDFs.
- Companion files: `convo.md` (cleaned conversation record) and `context.md` (data inventory, join map, target definition).

---

## 1. People and governance (S1)
| Who | Role (as inferred from S1) |
|---|---|
| Speaker 1 | Our side, analytics lead presenting the plan |
| Kashish (Speaker 2) | PayU sponsor; owns requirements; escalation point |
| Rahul (Speaker 3) | PayU risk; domain input on segments and integration types |
| Nikhil | PayU SPOC for all activities inside PayU; data owner, shared the tables (S2 Speaker 1) |
| Mahi | PayU; did an earlier vintage analysis (S2) |
| Pragati Sangal, Yazdan | Our side (S2/C1) |

- [CONFIRMED] CEO-level visibility. Escalate any timeline risk to Kashish early.
- [CONFIRMED] Weekly sync with the PayU risk team to get design and feature input.
- [CONFIRMED] Reproducibility request: keep separate, traceable tables for model and analysis datasets so every result can be traced to its source data.
- [ASSUMPTION] Speaker labels are inferred from how people address each other in the transcript.
- [CONFIRMED] (S2) Weekly call with everyone, proposed for Tuesdays.

## 2. Timeline
- [CONFIRMED] **Model completion by end of February 2027.** This is the completion date, not the go-live date. A slip of a couple of days is tolerable; a slip of weeks is not.

## 3. Objectives
### 3.1 Merchant Behaviour Score (B-Score), forward-looking
- [CONFIRMED] Modelled on a credit-card behaviour score: P(merchant commits fraud in the next X transactions or Y days, whichever comes first).
- [CONFIRMED] X may scale with the merchant's volume, e.g. max(100 transactions, 10% of historical volume). The exact window is **[OPEN]** and should come from data analysis.
- [CONFIRMED] Intended uses:
  - Tune the existing 35–40 fraud rules by risk tier, for example relaxing cut-offs or skipping rules for the lowest-risk merchants.
  - Merchant transaction-limit management (raise or lower limits), as in credit-card limit management.

### 3.2 Suspicious Activity Detection, periodic
- [CONFIRMED] Review each merchant every X transactions or Y days, whichever comes first.
- [CONFIRMED] Check the last window for: known fraud patterns, deviation from the merchant's own history, and deviation from peers.
- [CONFIRMED] Can use supervised or unsupervised methods. The B-Score should feed into it.

## 4. Data requirements (S1)
| Item | Status |
|---|---|
| Transaction data | [CONFIRMED] available |
| Fraud tag (soft vs hard fraud) | **Superseded by S2:** there is NO soft/hard split and no fraud tag. The label is risky vs non-risky, derived from risk holds (see §4a) |
| Fraud reason / typology | [CONFIRMED] (S2) No typology. Free-text `risk_hold_reason__c` is generic and often blank. Website/KYC reasons = risky, not fraud |
| Fraud tag date | [CONFIRMED] (S2) the hold start = `createddate` of the Not On Hold→On Hold change in the history table. T4 sample rows all date from 2023-04-23, so **[OPEN]** whether the history covers holds before Apr 2023 |
| Merchant master | [CONFIRMED] `salesforce.opportunity_mv` |
| MCC grouping, plus other attributes for peer groups | [CONFIRMED] `opportunity_mv.mcc_code__c` plus category/sub-category/vertical; grouping logic still [OPEN] |
| Mature vs newly onboarded merchant definition | [OPEN] Mahi did a vintage analysis; ask for it |
| Integration type (seamless vs non-seamless) | [ASSUMPTION] `transactions.payment_flow` (seamless - browser / non-seamless) and/or `opportunity_mv.integration_type__c`; Nikhil unsure |
| Acquisition channel (organic/direct, enterprise sales, partnerships e.g. Shopify) | [CONFIRMED] in `opportunity_mv` (e.g. `leadsource`, `partner_source__c`, `sub_source__c`) |
| Customer identifiers (phone, email, card, VPA) | [CONFIRMED] phone and email are optional fields, so coverage varies by merchant |
| Existing 2 anomaly-detection merchant scores | [CONFIRMED] exist; history availability unknown |

| Customer geography | [CONFIRMED] (S2) only IP/cookie, and IP is unreliable; low priority |
| Data dictionary | [CONFIRMED] (S2) none formal; Nikhil to share his partial one |

### 4a. Tables (S2/C1) — full column lists in `context.md`
- T1 `consolidated_db.transactions`: transactions, customer, instrument, device
- T2 `salesforce.opportunity_mv`: merchant master; `settlement_status__c` = current status ('risk hold' = on risk hold)
- T3 `salesforce.risk_status_detail_mv`: hold records; `hold_type__c` ∈ {Post Hold, OB Hold, Pre Hold}; `current_status__c`; `mid__c`; `opportunity__c`
- T4 `salesforce.risk_status_detail_history_mv`: field-change history; `parentid` → T3.id; `field`, `oldvalue`, `newvalue`, `createddate`
- [OPEN] Which T2 column joins to `transactions.merchant_id` (`merchant_id__c` / `prod_mid__c` / `name`)?
- [OPEN] Nikhil may share 2–3 more tables.

### 4b. Target (S2)
- [CONFIRMED] PayU's earlier onboarding-model label: on hold within 3 months of onboarding AND on hold ≥ 1 month. The ≥ 1-month rule filters out holds made for document checks that end in release.
- [CONFIRMED] Nikhil's SQL: Post Hold, Not On Hold→On Hold transitions in T4 (`field='Current_Status__c'`); `held_for_30_days` = next change is NULL or ≥ 30 days later.
- [CONFIRMED] "The final target is your call."
- [OPEN] C1 note says "on hold 3 months + 1 more month", which conflicts with the audio and SQL. Confirm with Nikhil.
- [OPEN] Where are confirmed-fraud (GST/LEA) cases recorded?
- [PROPOSED] B-Score event = a qualifying Post Hold (≥ 30 days) starting in the performance window. Fix right-censoring (an open hold must be ≥ 30 days old at cut-off). Use reason text to exclude non-fraud holds in the label-quality work.

## 5. Methodology
### Decisions
- D1 [PROPOSED, agreed] **Start with a supervised model.** Rahul reports enough fraud tags, so target augmentation is not needed initially.
- D2 [PROPOSED, agreed] **Segments:** build one overall model first, validate it on every segment, and build custom models only where it underperforms. Rahul preferred segmenting first; Kashish said to decide this during analysis. The choice of a split model for seamless vs non-seamless merchants stays **[OPEN]**.
- D3 [PROPOSED] Snapshot-based design, with stratified sampling within peer groups (MCC and other attributes) and an independent out-of-sample/out-of-time holdout.
- D4 [PROPOSED] Feature families:
  - Baseline, long-term: e.g. 180-day transaction count and average ticket size.
  - Signal/velocity: near term (3 days, 1 week) vs longer term (2–3 or 6 months).
  - Self-deviation and peer-deviation.
- D5 [PROPOSED] Explainability: local SHAP values give reason codes, and rules on top of them assign a likely fraud typology to each flagged merchant.
- D6 [CONFIRMED] Unsupervised outlier vs label overlap analysis (finding untagged frauds): **low priority, end of project, not a blocker.**
- D7 [CONFIRMED, high interest] **Label-quality analysis.** Use fraud reasons to find frauds that cannot be identified from our data (e.g. GST or law-enforcement driven tags), and measure the label false-positive rate. Kashish: the fraud rate is high, the India team tags conservatively, and many internally believe there are many false positives.
  - Note: Kashish disagrees that externally triggered frauds are invisible in the data. Such merchants often also misuse the PayU platform. Test this rather than assume it.
- D8 [CONFIRMED] Compare against the 2 existing anomaly models for replacement or a combined decision grid. Historically, unsupervised models added some orthogonal signal over supervised ones.

### Feature ideas from PayU (S1)
- Round-amount transactions
- Repeated use of the same UPI handle
- Share of the merchant's customers never seen elsewhere on PayU
- Further recent-incident insights promised by Nikhil and Rahul

### Candidate segments
New vs mature · active vs inactive · high vs low volume · data-sharing level (phone/email coverage) · integration type (seamless vs non-seamless; non-seamless gives IP and browser data from the checkout page) · acquisition channel · MCC/peer group

## 6. Open questions
1. ~~Soft vs hard fraud~~ answered in S2: no such split. New question: final hold-based target parameters (hold type, duration, onboarding window) and the C1 vs audio discrepancy.
2. Hold start/end come from T4. How far back does T4 go (all sample rows are dated 2023-04-23)? Meaning of Pre/OB/Post Hold?
3. Fraud reason coverage and taxonomy.
4. Tables are known (4). Still open: history depth of each, the MID join key, access/environment, and the extra tables.
5. Mature-merchant definition: get Mahi's vintage analysis.
6. Business attributes for peer grouping beyond MCC.
7. Base fraud rate overall and by segment.
8. Performance window for the B-Score (values of X and Y).
9. Cadence for Suspicious Activity Detection, and how its output is consumed (alerts, review queue?).
10. Details of the 2 existing anomaly models: inputs, score history, current use.
11. Merchants on hold: are their post-hold transactions in the data? This is a leakage risk.
12. Source of confirmed-fraud (GST/LEA) cases.
13. Seamless vs non-seamless: confirm that `payment_flow` is the right field.
14. Possible contradiction to raise with Kashish: S1 said a soft/hard tag exists; S2 says none exists.

## 7. Experiments
_None yet._

## 8. Change log
- 2026-12-10: Log created from the S1 transcript.
- 2026-12-11: Added S2, C1, C2 and the 4 table schemas. Created `convo.md` and `context.md`.
- 2026-12-11: Re-checked the rescanned PDFs. T2 (143 cols), T3 (31) and T4 (9) are complete. T1 has rows 1–5 above `s_no` cut off; asked for the full column list. Added `device_family` to T1.
- 2026-12-11: `PayU_Table_Column_Inventory.xlsx` added as the reference column list (97/143/31/9). Field names normalised to `__c`. Added `target_build_draft.sql` (extends Nikhil's snippet; not yet run).
- 2026-12-11: Created `PayU_Merchant_Risk_Project_Brief.pptx` (13 slides: objective, data, target, SQL, approach, plan, asks).
- 2026-12-11: Added `sql/01_data_profiling.sql` (profiling pack, ~40 queries, Redshift syntax; results to come back as photos).
- 2026-12-11: S3 (Akshat call on query practice) added. Rules: named columns only, date filter, chunks of 6 months or less, under 30 min. Profiling pack rewritten as v2 (`sql/01_data_profiling.sql`: merchant × month temp table built in 6-month chunks, samples of 1 or 7 days). v1 moved to `sql/archive/`.
- 2026-12-11: Added `sql/00_query_monitor.sql`, Redshift system-table queries to watch a running query from a second tab (status, queue time, rows done per step, cancel, run history).
- 2026-12-11: Added `sql/02_column_values.sql` (generated from the inventory by `sql/gen_02_column_values.py`): types of every column, fill and distinct counts for all 280 columns, top-12 values for categorical columns (one row per column, LISTAGG), date ranges, and keyword buckets for the hold comments. PII is shown only as counts.
