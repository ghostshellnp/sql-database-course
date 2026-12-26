# 22 - Secret: Sharding and Partitioning

Partitioning splits one table (range/list/hash) inside a DB; sharding splits across servers by shard key. Choose high-cardinality, evenly distributed key matching query patterns (user_id, tenant_id). Hot shards, cross-shard joins/transactions are hard; resharding is painful: plan consistent hashing.

## Examples
```sql
-- PostgreSQL range partitioning
CREATE TABLE events (id BIGINT, created_at DATE, data JSONB) PARTITION BY RANGE (created_at);
CREATE TABLE events_2026 PARTITION OF events FOR VALUES FROM ('2026-01-01') TO ('2027-01-01');
-- MySQL
CREATE TABLE events (id BIGINT, created_at DATE) PARTITION BY RANGE (YEAR(created_at))
 (PARTITION p2026 VALUES LESS THAN (2027));
```
Partition pruning skips irrelevant partitions. Archive/drop old partitions instantly.

## Exercises
Pick shard key for multi-tenant SaaS; partition orders by month; cross-shard report strategy.
## Answers
tenant_id; range by created_at; scatter-gather + aggregate in app/warehouse.
