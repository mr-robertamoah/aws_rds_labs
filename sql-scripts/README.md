# AWS RDS Labs - SQL Scripts Directory

**Student:** RA (Your Initials)  
**Purpose:** SQL scripts for comprehensive AWS RDS testing and learning  
**Region:** us-east-1 (primary), us-west-2 (cross-region testing)

## 📁 Script Organization

### Lab 1: RDS Instance Creation and Basic Operations
- **`lab1-mysql-basic-operations.sql`** - MySQL basic connectivity and operations
- **`lab1-postgresql-basic-operations-simple.sql`** - PostgreSQL basic connectivity and operations

### Lab 2: Multi-AZ Deployment and Failover Testing  
- **`lab2-multi-az-failover-testing.sql`** - Multi-AZ setup and failover verification

### Lab 3: Read Replicas and Performance Scaling
- **`lab3-read-replica-testing.sql`** - Read replica creation and replication lag testing

### Lab 4: Automated Backups and Point-in-Time Recovery
- **`lab4-backup-recovery-testing.sql`** - Backup creation and disaster recovery testing

## 🎯 Resource Naming Convention

All resources use the prefix **`RA-`** (your initials):

### RDS Instances
- `ra-mysql-lab1` - Primary MySQL instance
- `ra-postgres-lab1` - Primary PostgreSQL instance  
- `ra-mysql-replica-local` - Local read replica
- `ra-mysql-replica-west` - Cross-region read replica (us-west-2)
- `ra-mysql-restored` - Point-in-time recovery instance

### Security Groups
- `ra-mysql-sg` - MySQL security group
- `ra-postgres-sg` - PostgreSQL security group

### Database Names
- `labdb` - Primary database for all testing

## 🔧 How to Use These Scripts

### Prerequisites
1. **Container Setup** (from main directory):
   ```bash
   docker compose up -d
   ```

2. **Get RDS Endpoints** from AWS Console for each instance

### Execution Method

#### For MySQL Scripts:
```bash
# Connect to MySQL container
docker exec -it mysql-rds-client bash

# Connect to RDS instance
mysql -h [YOUR-RDS-ENDPOINT] -P 3306 -u admin -p
# Password: Lab123456!

# Run script sections manually or copy/paste
```

#### For PostgreSQL Scripts:
```bash
# Connect to PostgreSQL container  
docker exec -it postgres-rds-client bash

# Connect to RDS instance
psql -h [YOUR-RDS-ENDPOINT] -p 5432 -U postgres -d postgres
# Password: Lab123456!

# Run script sections manually or copy/paste
```

## 📋 Script Execution Guide

### Lab 1: Basic Operations
1. **Run `lab1-mysql-basic-operations.sql`**
   - Tests basic MySQL connectivity
   - Creates test tables and data
   - Verifies database functionality

2. **Run `lab1-postgresql-basic-operations-simple.sql`**
   - Tests basic PostgreSQL connectivity
   - Creates test tables with SERIAL columns
   - Uses PostgreSQL-specific commands (\l, \d, \dt)

### Lab 2: Multi-AZ Testing
1. **Run Phase 1** of `lab2-multi-az-failover-testing.sql`
   - Record baseline state before Multi-AZ
2. **Enable Multi-AZ** in AWS Console
3. **Run Phase 2** - Verify Multi-AZ setup
4. **Initiate Failover** in AWS Console  
5. **Run Phase 4** - Verify post-failover state

### Lab 3: Read Replica Testing
1. **Run Master queries** from `lab3-read-replica-testing.sql`
   - Creates replication test data
2. **Create Read Replicas** in AWS Console
3. **Run Read Replica queries** on each replica
   - Test read-only functionality
   - Measure replication lag
4. **Promote Replica** and test write functionality

### Lab 4: Backup and Recovery Testing
1. **Run Phase 1** - Create baseline data
2. **Create Manual Snapshot** in AWS Console
3. **Run Phase 2** - Add more data
4. **Run Phase 3** - Simulate data loss (DROP TABLE)
5. **Perform Point-in-Time Recovery** in AWS Console
6. **Run Phase 4** - Verify recovery on new instance

## 📊 Expected Query Results

### Lab 1 Results
```sql
-- MySQL version should show 8.0.x
SELECT VERSION(); -- MySQL 8.0.43

-- PostgreSQL version should show 15.x
SELECT version(); -- PostgreSQL 15.14
```

### Lab 2 Results
```sql
-- Hostname should change after failover
SELECT @@hostname; -- Different values before/after failover
```

### Lab 3 Results
```sql
-- Read replicas should show read-only status
SELECT @@read_only; -- 1 (ON) for replicas, 0 (OFF) for master/promoted
```

### Lab 4 Results
```sql
-- Dropped table should be recovered
SHOW TABLES; -- backup_test should exist in restored instance
```

## 🚨 Important Notes

### Data Persistence
- **Lab 1**: Test data persists for later labs
- **Lab 2**: Data survives failover (verify this!)
- **Lab 3**: Data replicates to read replicas
- **Lab 4**: Recovery restores data to specific point in time

### Security Considerations
- Scripts use standard lab credentials (`admin`/`Lab123456!`)
- Security groups must allow your IP address
- Public accessibility required for lab environment

### Cost Management
- Run labs sequentially to minimize costs
- Delete instances immediately after each lab
- Monitor AWS billing dashboard

### Troubleshooting
```sql
-- Connection issues
SHOW PROCESSLIST; -- MySQL
SELECT * FROM pg_stat_activity; -- PostgreSQL

-- Replication issues  
SHOW MASTER STATUS; -- MySQL master
SHOW SLAVE STATUS; -- MySQL replica (if using traditional replication)
```

## 📈 Lab Assessment Data Collection

### Timing Measurements
Record these times for assessment:
- Instance creation time
- Multi-AZ enablement time  
- Failover duration
- Backup/recovery time

### Performance Metrics
Collect these metrics:
- Connection establishment time
- Query response times
- Replication lag measurements

### Cost Analysis
Document costs for:
- Single-AZ vs Multi-AZ instances
- Read replica additional costs
- Storage costs for backups
- Cross-region data transfer

## 🔄 Cleanup Procedures

After each lab, clean up resources:

### SQL Cleanup (Optional)
```sql
-- Remove test data
DROP TABLE IF EXISTS test_table;
DROP TABLE IF EXISTS backup_test;
DROP TABLE IF EXISTS replication_test;
```

### AWS Console Cleanup (Required)
1. Delete RDS instances in correct order:
   - Read replicas first
   - Main instances last
2. Delete manual snapshots
3. Delete custom security groups
4. Verify no resources remain

## 📝 Lab Report Template

Document these findings:

### Lab 1
- MySQL vs PostgreSQL setup differences
- Instance availability times
- Connection success confirmations

### Lab 2  
- Multi-AZ enablement duration
- Failover timing results
- Data consistency verification

### Lab 3
- Local vs cross-region replication lag
- Read replica performance comparison
- Promotion testing results

### Lab 4
- Backup creation timing
- Point-in-time recovery accuracy
- Data integrity verification

## 🎓 Assessment Questions Answers

Use these scripts to answer:

1. **Key differences between MySQL and PostgreSQL?**
   - Compare syntax differences in Lab 1 scripts
   - Note connection method differences

2. **Instance availability timing?**
   - Record times from actual lab execution
   - Compare with cost calculations

3. **Multi-AZ failover behavior?**
   - Use Lab 2 timing measurements
   - Verify data persistence results

4. **Read replica replication lag?**
   - Use Lab 3 timestamp comparisons
   - Compare local vs cross-region performance

5. **Point-in-time recovery accuracy?**
   - Use Lab 4 data recovery verification
   - Compare before/after data states

---

**Remember:** These scripts are designed for learning. Always clean up AWS resources to avoid unexpected charges!
