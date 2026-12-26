# 23 - Secret: JSON in SQL

Use JSON/JSONB for flexible attributes, not for core relational data you join/filter constantly. PostgreSQL JSONB + GIN index is powerful; MySQL JSON functions.

## Examples
```sql
-- PostgreSQL
CREATE TABLE events (id INT PRIMARY KEY, data JSONB);
INSERT INTO events VALUES (1,'{"user":"Asha","tags":["sql","db"],"score":95}');
SELECT data->>'user', (data->>'score')::int FROM events;
SELECT * FROM events WHERE data @> '{"user":"Asha"}';
SELECT * FROM events WHERE data->'tags' ? 'sql';
CREATE INDEX idx_events_data ON events USING GIN(data);
UPDATE events SET data=jsonb_set(data,'{score}','100') WHERE id=1;
-- MySQL
SELECT JSON_EXTRACT(data,'$.user'), data->>'$.score' FROM events;
SELECT * FROM events WHERE JSON_CONTAINS(data,'"sql"','$.tags');
```

## Exercises
Store product attributes as JSON, query by brand, index it, update a field.
## Answers
Use containment @> with GIN (PostgreSQL) or generated column + index (MySQL).
