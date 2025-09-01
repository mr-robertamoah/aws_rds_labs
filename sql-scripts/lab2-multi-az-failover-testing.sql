-- Lab 2: Multi-AZ Deployment and Failover Testing
-- Student: RA (Your Initials)
-- Instance: ra-mysql-lab1 (Multi-AZ enabled)
-- Connection: mysql -h [YOUR-MYSQL-ENDPOINT] -P 3306 -u admin -p

-- Test connection still works after Multi-AZ enablement:
SELECT @@hostname;
SHOW DATABASES;
EXIT;
