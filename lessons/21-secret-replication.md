# 21 - Secret: Replication

Primary (writes) -> replicas (reads/failover) via WAL/binlog streaming. Synchronous (no data loss, slower) vs asynchronous (lag, possible loss). Read-your-writes problem: read from primary or wait for lag.

Concepts: replication lag, failover/promotion, split-brain, quorum, logical vs physical replication, CDC (change data capture), read replicas for analytics.

## Examples
```sql
-- PostgreSQL check lag on replica
SELECT now()-pg_last_xact_replay_timestamp() AS lag;
-- MySQL
SHOW REPLICA STATUS; -- Seconds_Behind_Source
```
Monitor lag, alert, test failover, keep replica config identical, use connection routing/proxy.

## Exercises
Explain sync vs async, lag impact on checkout confirmation page, failover steps.
## Answers
Async risks stale reads/loss; read own writes from primary; promote replica, repoint app, rebuild old primary as replica.
