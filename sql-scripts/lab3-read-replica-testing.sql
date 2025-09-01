-- Lab 3: Read Replicas and Performance Scaling
-- Student: RA (Your Initials)

-- MASTER INSTANCE (ra-mysql-lab1):
-- Connection: mysql -h [MASTER-ENDPOINT] -P 3306 -u admin -p
SELECT * FROM labdb.test_table;
SELECT NOW();
EXIT;

-- READ REPLICA (ra-mysql-replica-local):
-- Connection: mysql -h [REPLICA-ENDPOINT] -P 3306 -u admin -p
SELECT * FROM labdb.test_table;
-- Try write operation (should fail):
-- INSERT INTO labdb.test_table VALUES (2, 'This should fail');
SELECT NOW();
EXIT;
