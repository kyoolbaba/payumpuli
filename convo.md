# PayU Merchant Fraud: Conversation Record

A cleaned record of every stakeholder conversation so far. The raw transcripts are auto-transcribed and garbled in places, so this file keeps the meaning, not the exact wording. Timestamps point back to the raw file. Wherever the meaning had to be inferred, the text says so with **[inferred]**.

| ID | Date | Type | Raw source |
|---|---|---|---|
| S1 | 2026-12-03 | Kick-off / plan walkthrough | `Payu marchants fraud_261203_110900.txt` |
| S2 | 2026-12-10 | Data walkthrough with PayU | `Payufirst discuss_261210_171016.txt` |
| C1 | 2026-12-10, 3:59 PM | Teams chat note by Pragati Sangal (summary of S2) | `ChatGPT Image Dec 11, 2026, 01_36_14 AM.webp` |
| C2 | 2026-12-10 | SQL snippet shared in S2 (risk-hold logic) | `ChatGPT Image Dec 11, 2026, 01_36_23 AM.webp` |
| S3 | 2026-12-11 | Call with Akshat (PayU analyst): how to query the big tables | `Akshat sql writing style_261211_120333.txt` |

---

## S1: Kick-off, 2026-12-03

**Participants [inferred]:** Speaker 1 = our analytics lead (presenting the plan); Speaker 2 = Kashish (PayU sponsor); Speaker 3 = Rahul (PayU risk). Nikhil = PayU SPOC (named, not speaking).

### Governance
- (00:40) **Kashish:** keep separate tables for the model and for analysis, so the work is repeatable and traceable to its data. Nikhil is the SPOC for all activities inside PayU.
- (19:30) Kashish: take inputs from the PayU risk team through a weekly sync.
- (19:57–20:31) **Kashish:** the CEO has direct visibility and dislikes missed timelines. **End of Feb 2027 is committed as the completion date** for these models (not the go-live date). A slip of 2 days is acceptable; a slip of weeks is not. Escalate to Kashish whenever the timeline is at risk.
- (26:51) Kashish: escalate to them if anyone at PayU is unresponsive.

### Data asked for
- (01:29) Speaker 1 asked for transaction data, the fraud tag (soft vs hard), and the fraud reason.
- (01:53) **Kashish:** all of these are available. On fraud reasons: "whatever we have, we'll share."
- (05:38–07:16) Speaker 1 asked for a merchant master, MCC grouping plus other attributes for peer groups (needs business input), and a mature vs newly onboarded definition. Kashish believes one may already exist; otherwise we derive it from vintage or stabilisation curves.

### Unidentifiable frauds and label quality
- (02:08–04:19) **Speaker 1:** some frauds are tagged from external information (GST non-compliance, law-enforcement requests). If those signals are not in our data, they are noise for the model.
- (04:26–04:58) **Kashish disagreed:** when GST or law-enforcement agencies approach PayU, the merchant is usually already on hold. Merchants that break rules outside PayU usually misuse PayU too, so a good share should be catchable. "Check the data."
- (23:05–24:14) Speaker 1: use the fraud reason to find frauds that are not identifiable from the data, and exclude them from evaluation if they drive misclassification.
- (24:19–24:31) **Kashish:** "more interested in this." There is a running belief inside PayU that there are many false positives.

### Plan / methodology (presented by Speaker 1)
- (07:22) Snapshot selection once the data is accessible. Stratified sampling within peer groups (MCC and others). An independent out-of-sample set.
- (08:00–08:46) Features: baseline features (180-day transaction count, average ticket size) and signal/velocity features (last 3 days or 1 week vs 2–3 or 6 months).
- (08:46–09:30) Target augmentation is not needed at first, because **Rahul said there are enough fraud tags**. Start with a supervised model.
- (09:30–10:19) Use local SHAP values to build reason codes, then rules on top of them to assign a likely fraud typology.

### Segmentation (Rahul)
- (10:35–12:08) **Rahul:** merchants differ: newly onboarded vs old, high-volume vs low, active vs inactive, and by how much data the merchant shares. Phone and email are optional fields in transactions, so for some merchants the user can only be identified through the card or VPA. Rahul suggested segmenting first and then deciding where models are needed.
- (12:26–13:20) **Speaker 1:** build an overall model, validate it on every segment, and build custom models only where it fails.
- (13:20–13:47) **Rahul:** integration type is a key segment. With seamless integration there is no PayU page. With non-seamless integration a PayU checkout page opens, which captures IP, browser and similar data.
- (18:01–18:41) Speaker 1: non-seamless merchants may need a separate model because their input data differs. **Kashish:** evaluate this during the analysis.

### What Kashish wants: two deliverables
- (13:47–16:14) **B-Score equivalent:** like a credit-card behaviour score, "the merchant goes bad in the next X transactions or Y days, whichever is earlier." Use the data to decide X and Y. It serves as a "level of trust." Uses:
  - Tune the 35–40 existing fraud rules, e.g. skip rules or change cut-offs for the lowest-risk segment.
  - Merchant limit management, raising and lowering transaction limits the way credit-card limits are managed (merchants may "bust out").
- (15:05–15:49) **Suspicious activity review:** review each merchant every X transactions or Y days, whichever comes first. Check the last window against known fraud patterns, the merchant's own past trend, and its peers. The method can be supervised or unsupervised, and the B-Score should feed into it.
- (16:39–17:02) X may depend on volume, e.g. max(100 transactions, 10% of volume).
- (17:06–17:57) **Acquisition channel** segment: organic/website, enterprise sales, or partnerships (e.g. Shopify). More touch points mean more trust, and enterprise-sourced merchants are likely genuine.

### Feature ideas from PayU
- (18:41–19:30) **Kashish:** Nikhil and Rahul should share insights from recent incidents: round amounts, the same UPI handle used repeatedly, and so on. Also score each merchant's customers. A merchant whose customers have never been seen anywhere else on PayU is suspicious, because PayU is very large.

### Unsupervised vs labels, and the existing models
- (21:00–21:55) Speaker 1: find outliers with an unsupervised model, check how far they overlap with the fraud tags, and consider re-tagging.
- (22:02–22:43) **Kashish:** the fraud rate is already high. This is **low priority, for the end of the project, and not a blocker**. It might add 0.5–1% more suspicious merchants.
- (23:00) Kashish: the India team tags on the conservative side.
- (25:22–26:17) **Kashish:** 2 anomaly-detection merchant models already exist. They loosely capture self- and peer-deviation. Evaluate whether to replace them. Historically, an unsupervised model added some orthogonal signal over the supervised one. Speaker 1: the new model should be a superset of both. Agreed to evaluate after the model is built.

---

## S2: Data walkthrough, 2026-12-10

**Participants [inferred]:** Speaker 1 = PayU (most likely **Nikhil**; C1 says "tables shared by Nikhil"). Speaker 2 = our side. Pragati Sangal (our side) is addressed at 21:37. C1 says Yazdan was not on the call. Some late lines tagged "Speaker 1" (e.g. 21:44) are probably Pragati **[inferred]**.

### Tables and where things live
- (00:00–00:25) **Nikhil:** shared the table that stores risk-hold flags, i.e. when the risk team put a merchant on hold. Hold reasons are in the same table, **but they are generic, not accurate or specific**.
- (00:39–01:03) Onboarding, customer, payment-instrument and IP data are all in the transaction data (`consolidated_db.transactions`). Report anything missing.
- (01:07–01:25) **Vintage** and **activity (active/inactive)** are derivable from transaction data. **MCC and line of business** are in the Salesforce table, which is the merchant master.
- (01:36–01:58) **Integration type (seamless/non-seamless):** Nikhil is not sure where it lives. Check the transaction table; if it is not there, Nikhil will ask someone.
  - *Our note: the sample shows `transactions.payment_flow` = "seamless - browser" / "non-seamless". See context.md.*
- (02:05–02:50) **Acquisition channel (enterprise / partner / organic), entity type and line of business:** all in the Salesforce table, e.g. whether the merchant is direct or a partner merchant.
- (03:07–03:24) Nikhil will share the relevant table names, perhaps 2–3 more tables.
- (16:37–18:35) There is **no formal data dictionary**. Nikhil has a personal one that does not cover every table and will share it.
- (19:22) Summary: **transactions are in the transaction table, merchant information is in the Salesforce table, and risk-hold history is in the 2 risk tables.**
- (20:01) The **current** hold status is in the Salesforce table (on hold vs active).
- (21:00–21:16) Customer geography: IP and cookie data are available, but **IP is not considered reliable**. Customer geography was rated least important.

### Prior analyses
- (03:50) **Vintage analysis** was done earlier by Mahi (PayU). Connect with Mahi.
- (04:13–04:22) No analysis exists of merchants with rich vs limited customer information.

### How a "risky" merchant is defined (the target)
- (04:52–05:07) Speaker 2 asked whether merchant fraud is just an anomaly, e.g. a sudden spike from 900 to 10,000 transactions.
- (05:07–05:52) **Nikhil:** anomaly is one part. For a supervised model, risky = the risk team put the merchant on **settlement hold**. In PayU's earlier **onboarding risk model**, the definition was: **the merchant went on hold within 3 months of onboarding and stayed on hold for at least 1 month.**
- (05:52) "You can decide what exact flag you want to create." Nikhil will share the hold/release history table.
- (06:14–06:43) Nikhil: there are no other rule-based labels. The ≥1-month condition exists because the risk team often puts a merchant on hold, asks for documents, and releases it once verified. Staying on hold for a month gives more confidence.
- (06:52–07:30) **No soft/hard fraud split exists. The label is only "risky vs non-risky."** *(This contradicts S1, where a soft/hard tag was said to exist.)*
- (07:32–08:16) **No fraud typology or hierarchy exists**, only the generic free-text reasons the risk team writes when putting a merchant on hold.
- (08:16–09:00) We asked for 10–15 real fraud examples. Nikhil: find them yourself. Merchants on risk hold in the Salesforce table are the risky ones.
- (11:27–12:18) In `salesforce.opportunity_mv`, column **`settlement_status__c`**: a value of **risk hold** means the risk team put the merchant on hold. This is the **current** status only. The history table holds every hold/release transition per merchant.
- (12:33–13:07) Reason columns: `ob_hold_reason_email_content__c` is the **onboarding** hold reason. `risk_hold_reason__c` holds risk-hold reasons, but **it is not filled in all cases**.
- (13:07–13:49) Example reason "website error / website status": **risky, not fraud**, because PayU cannot identify or validate the merchant. **Confirmed fraud (GST or law-enforcement cases):** Nikhil must check where that information lives. Otherwise the target is the hold-based definition.
- (13:50) "What you take as target is your call."

### SQL snippet
- (16:20–18:07) Nikhil shared a SQL snippet (C2) that is a small part of a larger query, to show how the 2 risk tables are used. The tables are named "details" and "detail history." Filter by `createddate` when sampling.

### Next steps
- (21:28) Start with the 4 tables. Our side will decide what data to use.
- (21:44) Explore the data first and build a supervised model.
- (22:09–22:23) **Weekly call with everyone**, proposed for **Tuesday**. Nikhil agreed.

---

## C1: Teams chat note, Pragati Sangal, 2026-12-10 3:59 PM

> Tables shared by Nikhil
> transaction data -- consolidated_db.transactions
> merchant data -- salesforce.opportunity_mv
> Risk hold history -- salesforce.risk_status_detail_mv, salesforce.risk_status_detail_history_mv
>
> connect with Mahi for vintage analysis
> Fraud Target - risky or non-risky (based on payu current model -- settlement_status__c = 'risk hold') - risky frauds [cut off] actual fraud fraud
> target definition -- if a merchant has stayed on hold for 3 months and then 1 more extra month then those are risky merchants

Earlier messages: at 1:28 PM Pragati wrote "he didn't add Yazdan in call. just two of us. you will connect with him before the call?"; at 3:31 PM, "joining".

**Discrepancy:** C1 says "stayed on hold for 3 months and then 1 more month." The S2 audio (05:28, 06:14) says "went on hold **within 3 months of onboarding** and **stayed on hold ≥ 1 month**." The C2 SQL tests hold duration ≥ 30 days. **Treat the S2 audio + SQL version as correct; confirm with Nikhil.**

## C2: SQL snippet (transcribed from the photo)

```sql
status_history AS (
  SELECT
    CAST(b.mid__c AS BIGINT) AS merchant_id,
    c.createddate,
    c.oldvalue,
    c.newvalue,
    LEAD(c.createddate) OVER (
      PARTITION BY CAST(b.mid__c AS BIGINT)
      ORDER BY c.createddate
    ) AS next_createddate
  FROM salesforce.risk_status_detail_mv b
  JOIN salesforce.risk_status_detail_history_mv c
    ON b.id = c.parentid
   AND c.field = 'Current_Status__c'
  WHERE b.hold_type__c = 'Post Hold'
),

holds AS (
  SELECT
    merchant_id,
    createddate      AS hold_start_date,
    next_createddate AS hold_end_date,
    CASE
      WHEN next_createddate IS NULL
        OR DATEDIFF(days, createddate, next_createddate) >= 30
      THEN 1 ELSE 0
    END AS held_for_30_days
  FROM status_history
  WHERE oldvalue = 'Not On Hold'
    AND newvalue = 'On Hold'
)
```
The photo shows escaped quotes (`\'...\'`); they are dropped here. Custom fields use a double underscore (`mid__c`, `hold_type__c`), which the column inventory confirms.

---

## S3: Query practice call with Akshat, 2026-12-11

Akshat is a PayU analyst who does both analysis and modelling. We asked how they handle full scans of the transactions table.

- **Pick only the columns you need.** The table has 200+ columns, so `SELECT *`, even with a filter on a single ID, hung for us that morning (04:03). Read the column list once and keep only the useful ones (04:03, 05:26).
- **Always filter on date, and keep windows short.** Their work rarely goes back to 2020. They normally use data from 2024 onward, usually only the last 6–8 months (01:00–01:26).
- **Use chunks for long history.** Run in 4–6 month chunks. A full-history query gets aborted after about 45 min to 1 hour (00:31–01:00, 01:51).
- **Runtime guide:** about 5–6 months for all merchants with about 10 columns runs in 15–20 min. Keep every query under 30 min (02:35–03:32).
- **For a sample of merchants** (e.g. 50), filter to those merchants and use each merchant's min/max date to limit the range (00:11, 01:26).
- **No data dictionary exists** as far as Akshat knows. Nikhil may have a personal one; ask him (05:37–06:09).
- Akshat agreed to help with blockers.

**Effect on our work:** the profiling pack was rewritten as v2 (`sql/01_data_profiling.sql`, v1 archived). Transaction samples cover 1 or 7 days. A merchant × month summary table is built once in 6-month chunks from 2024-01. All trend, vintage, join-key and target queries read that summary instead of the big table.

