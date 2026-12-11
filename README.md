# payumpuli

SQL and working notes for the PayU merchant risk project (B-Score and suspicious activity detection).

- `sql/00_query_monitor.sql`: watch a running query (Redshift system tables)
- `sql/01_data_profiling.sql`: profiling pack v2 (date-filtered, chunked, under 30 min per query)
- `sql/02_column_values.sql`: fill rate, distinct counts and top values for every column
- `sql/gen_02_column_values.py`: generator for 02 (from the column inventory)
- `target_build_draft.sql`: draft target (risky merchant label) build
- `context.md`, `convo.md`, `PROJECT_LOG.md`: project context, discussion record, log

Outputs are aggregates only; no customer PII is queried for display.
