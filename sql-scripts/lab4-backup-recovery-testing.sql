-- Lab 4: Automated Backups and Point-in-Time Recovery
-- Student: RA (Your Initials)

-- ORIGINAL INSTANCE (ra-mysql-lab1):
-- Connection: mysql -h [YOUR-MYSQL-ENDPOINT] -P 3306 -u admin -p
USE labdb;
CREATE TABLE backup_test (
  id INT PRIMARY KEY,
  data VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO backup_test VALUES (1, 'Before snapshot', NOW());
SELECT * FROM backup_test;

-- After manual snapshot, add more data:
INSERT INTO backup_test VALUES (2, 'Data to be lost', NOW());
INSERT INTO backup_test VALUES (3, 'More data to lose', NOW());
SELECT * FROM backup_test;
SELECT NOW();

-- Simulate accidental deletion:
DROP TABLE backup_test;
SHOW TABLES;
EXIT;

-- RESTORED INSTANCE (ra-mysql-restored):
-- Connection: mysql -h [RESTORED-INSTANCE-ENDPOINT] -P 3306 -u admin -p
USE labdb;
SHOW TABLES;
SELECT * FROM backup_test;
EXIT;
