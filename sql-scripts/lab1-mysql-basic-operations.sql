-- Lab 1: MySQL Basic Operations
-- Student: RA (Your Initials)
-- Instance: ra-mysql-lab1
-- Connection: mysql -h [YOUR-MYSQL-ENDPOINT] -P 3306 -u admin -p

-- Test commands from Lab 1:
SHOW DATABASES;
USE labdb;
CREATE TABLE test_table (id INT PRIMARY KEY, name VARCHAR(50));
INSERT INTO test_table VALUES (1, 'Test Data');
SELECT * FROM test_table;
EXIT;
