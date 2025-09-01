-- Lab 1: PostgreSQL Basic Operations
-- Student: RA (Your Initials)
-- Instance: ra-postgres-lab1
-- Connection: psql -h [YOUR-POSTGRES-ENDPOINT] -p 5432 -U postgres -d labdb

-- Test commands from Lab 1:
\l
\c labdb
CREATE TABLE test_table (id SERIAL PRIMARY KEY, name VARCHAR(50));
INSERT INTO test_table (name) VALUES ('Test Data');
SELECT * FROM test_table;
\q
