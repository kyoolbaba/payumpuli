/* =====================================================================
   Query monitor (Redshift). Run in a SECOND editor tab or connection
   while a long query runs in the first. All of these read system tables
   only, are instant, and do not slow the running query.
   Non-admin users see only their own queries, which is all we need.
   ===================================================================== */

-- M1 What is running for me right now, and for how long?
SELECT pid,
       status,
       starttime,
       ROUND(duration / 1000000.0 / 60, 1) AS minutes_running,
       LEFT(TRIM(query), 100) AS sql_text
FROM stv_recents
WHERE status = 'Running'
  AND user_name = current_user
ORDER BY starttime;
-- "pid" is what you use to cancel (M5).

-- M2 Queued or executing? (A query can wait in the queue before it starts.)
SELECT w.query                              AS query_id,
       TRIM(w.state)                        AS state,        -- Queued / Running / Returning
       ROUND(w.queue_time / 1000000.0, 0)   AS queue_secs,
       ROUND(w.exec_time  / 1000000.0, 0)   AS exec_secs,
       LEFT(MIN(TRIM(i.text)), 80)          AS sql_text
FROM stv_wlm_query_state w
LEFT JOIN stv_inflight i ON i.query = w.query
WHERE w.service_class > 5                  -- user queues only
GROUP BY 1, 2, 3, 4
ORDER BY exec_secs DESC;
-- Copy query_id from here for M3.

-- M3 Progress inside the query: rows processed so far, per step
--   Replace 123456 with query_id from M2. Rerun every few minutes and
--   watch the "scan" row count grow.
SELECT segment, step,
       TRIM(label)                         AS step_label,  -- scan / aggr / hash / sort ...
       SUM(rows)                           AS rows_so_far,
       ROUND(SUM(bytes) / 1048576.0, 0)    AS mb_so_far,
       MAX(is_diskbased)                   AS spilled_to_disk  -- 't' = running out of memory, slow
FROM stv_exec_state
WHERE query = 123456
GROUP BY 1, 2, 3
ORDER BY 1, 2;
-- Rough % done for a chunk in section T:
--   rows_so_far on the scan step / (Q-B3 n_txn per day x days in the chunk).
--   For a 6-month chunk that is about 180 x the Q-B3 count.

-- M4 History: how long did my recent queries take? (Photograph this instead of noting runtimes.)
SELECT query                                       AS query_id,
       starttime,
       ROUND(DATEDIFF(second, starttime, endtime) / 60.0, 1) AS minutes,
       aborted,                                    -- 1 = cancelled or timed out
       LEFT(TRIM(querytxt), 80)                    AS sql_text
FROM stl_query
WHERE userid = (SELECT usesysid FROM pg_user WHERE usename = current_user)
  AND starttime >= DATEADD(day, -1, GETDATE())
ORDER BY starttime DESC
LIMIT 30;

-- M5 Stop a query that will clearly exceed 30 min (use pid from M1)
-- CANCEL 98765;
-- or: SELECT pg_cancel_backend(98765);

-- M6 After it finishes: which step was the slow one? (query_id from M4)
SELECT seg, step, TRIM(label) AS step_label,
       ROUND(maxtime / 1000000.0, 0) AS max_secs,
       rows, ROUND(bytes / 1048576.0, 0) AS mb, is_diskbased
FROM svl_query_summary
WHERE query = 123456
ORDER BY seg, step;


/* ---------------------------------------------------------------------
   If you are on Redshift SERVERLESS, the stv_/stl_ tables are not there.
   Use these instead:
   --------------------------------------------------------------------- */
-- S1 Running and recent queries
-- SELECT query_id, status, start_time,
--        ROUND(elapsed_time / 1000000.0 / 60, 1)  AS minutes,
--        ROUND(queue_time   / 1000000.0, 0)       AS queue_secs,
--        LEFT(query_text, 80)                     AS sql_text
-- FROM sys_query_history
-- WHERE user_id = CURRENT_USER_ID
-- ORDER BY start_time DESC LIMIT 20;
-- S2 Progress per step of a running query
-- SELECT stream_id, segment_id, step_id, TRIM(step_name) AS step,
--        SUM(output_rows) AS rows_so_far, MAX(spilled_block_local_disk) AS spilled
-- FROM sys_query_detail WHERE query_id = 123456
-- GROUP BY 1, 2, 3, 4 ORDER BY 1, 2, 3;
