# AWS RDS Labs - Complete Learning Environment

Comprehensive AWS RDS laboratory environment with Docker containers for testing MySQL and PostgreSQL RDS instances, including SQL scripts for hands-on labs and complete documentation.

## Project Structure

```
aws_rds_labs/
├── docker-compose.yml                           # Container orchestration
├── Dockerfile.mysql                             # MySQL client container
├── Dockerfile.postgres                          # PostgreSQL client container
├── RA-RDS-Lab-Report.pdf                       # Final lab report (PDF)
├── RA-RDS-Screenshots/                          # Lab screenshots and evidence
├── sql-scripts/                                 # Lab SQL scripts directory
│   ├── README.md                               # SQL scripts documentation
│   ├── lab1-mysql-basic-operations.sql         # Lab 1: MySQL basic operations
│   ├── lab1-postgresql-basic-operations-simple.sql  # Lab 1: PostgreSQL operations
│   ├── lab2-multi-az-failover-testing.sql      # Lab 2: Multi-AZ testing
│   ├── lab3-read-replica-testing.sql           # Lab 3: Read replica testing
│   └── lab4-backup-recovery-testing.sql        # Lab 4: Backup & recovery testing
├── scripts/                                     # Additional utility scripts
└── README.md                                   # This file
```

## Lab Overview

This repository contains materials for four comprehensive AWS RDS labs:

### Lab 1: RDS Instance Creation and Basic Operations
- Create MySQL and PostgreSQL RDS instances
- Test basic database operations and connections  
- Compare MySQL vs PostgreSQL functionality
- Cost analysis for different instance types

### Lab 2: Multi-AZ Deployment and Failover Testing
- Enable Multi-AZ deployment for high availability
- Test automatic failover mechanisms
- Measure failover duration and impact
- Cost comparison: Single-AZ vs Multi-AZ

### Lab 3: Read Replicas and Performance Scaling
- Create local and cross-region read replicas
- Test read scaling and replication lag
- Read replica promotion for disaster recovery
- Geographic distribution strategies

### Lab 4: Automated Backups and Point-in-Time Recovery
- Configure automated backups and manual snapshots
- Simulate data loss scenarios
- Perform point-in-time recovery
- Backup strategy best practices

## Quick Start

1. **Build and start containers:**
   ```bash
   docker compose up -d
   ```

2. **Connect to MySQL RDS:**
   ```bash
   docker exec -it mysql-rds-client bash
   mysql -h your-mysql-endpoint.amazonaws.com -P 3306 -u admin -p
   ```

3. **Use lab SQL scripts:**
   ```bash
   # Copy SQL scripts into containers for execution
   docker cp sql-scripts/lab1-mysql-basic-operations.sql mysql-rds-client:/tmp/
   docker exec -it mysql-rds-client bash
   mysql -h your-mysql-endpoint.amazonaws.com -P 3306 -u admin -p < /tmp/lab1-mysql-basic-operations.sql
   ```

## SQL Scripts Usage

The `sql-scripts/` directory contains ready-to-use SQL scripts for each lab:

```bash
# Lab 1: Basic operations
mysql -h your-endpoint -u admin -p < sql-scripts/lab1-mysql-basic-operations.sql
psql -h your-endpoint -U postgres -d labdb -f sql-scripts/lab1-postgresql-basic-operations-simple.sql

# Lab 2: Multi-AZ testing  
mysql -h your-endpoint -u admin -p < sql-scripts/lab2-multi-az-failover-testing.sql

# Lab 3: Read replica testing
mysql -h your-endpoint -u admin -p < sql-scripts/lab3-read-replica-testing.sql

# Lab 4: Backup & recovery testing
mysql -h your-endpoint -u admin -p < sql-scripts/lab4-backup-recovery-testing.sql
```

## Container Details

### mysql-client
- **Base Image:** `mysql:8.0` (Oracle Linux)
- **Tools:** MySQL client, curl, wget, telnet, nmap-ncat, vim
- **Container:** `mysql-rds-client`

### postgres-client
- **Base Image:** `postgres:15` (Debian)
- **Tools:** PostgreSQL client, curl, wget, telnet, netcat, ping, dig, vim
- **Container:** `postgres-rds-client`

## Example Usage

### Testing MySQL RDS Connection

```bash
$ docker exec -it mysql-rds-client bash
bash-5.1# mysql -h ra-mysql-restored.clgcy46sqpyp.eu-west-1.rds.amazonaws.com -P 3306 -u admin -p
Enter password: 
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 14
Server version: 8.0.42 Source distribution

mysql> USE labdb;
Database changed
mysql> SHOW TABLES;
+-----------------+
| Tables_in_labdb |
+-----------------+
| backup_test     |
| test_table      |
+-----------------+
2 rows in set (0.16 sec)

mysql> SELECT * FROM labdb.backup_test;
+----+-----------------+---------------------+
| id | data            | created_at          |
+----+-----------------+---------------------+
|  1 | Before snapshot | 2025-08-31 22:18:32 |
+----+-----------------+---------------------+
1 row in set (0.22 sec)

mysql> exit;
Bye
bash-5.1# exit
```

### Testing PostgreSQL RDS Connection

```bash
$ docker exec -it postgres-rds-client bash
root@container# psql -h your-postgres.amazonaws.com -p 5432 -U postgres -d postgres
Password for user postgres: 
psql (15.x, server 15.x)
SSL connection (protocol: TLSv1.3, cipher: TLS_AES_256_GCM_SHA384)
Type "help" for help.

postgres=> \l
                                List of databases
   Name    |   Owner   | Encoding |   Collate   |    Ctype    
-----------+-----------+----------+-------------+-------------
 postgres  | rdsadmin  | UTF8     | en_US.UTF-8| en_US.UTF-8
 template0 | rdsadmin  | UTF8     | en_US.UTF-8| en_US.UTF-8
 template1 | rdsadmin  | UTF8     | en_US.UTF-8| en_US.UTF-8

postgres=> SELECT version();
                                                 version                                                 
--------------------------------------------------------------------------------------------------------
 PostgreSQL 15.x on x86_64-pc-linux-gnu, compiled by gcc, 64-bit

postgres=> \q
root@container# exit
```

## Network Testing

Both containers include network diagnostic tools:

```bash
# Test connectivity
$ docker exec -it mysql-rds-client bash
bash-5.1# telnet your-mysql-endpoint.amazonaws.com 3306
bash-5.1# nslookup your-mysql-endpoint.amazonaws.com

$ docker exec -it postgres-rds-client bash
root@container# telnet your-postgres-endpoint.amazonaws.com 5432
root@container# ping your-postgres-endpoint.amazonaws.com
```

## Useful Commands

```bash
# Build containers
docker compose build

# Start containers
docker compose up -d

# Stop containers
docker compose down

# View logs
docker compose logs mysql-client
docker compose logs postgres-client

# Check container status
docker compose ps

# Connect to containers
docker exec -it mysql-rds-client bash
docker exec -it postgres-rds-client bash
```

## Lab Documentation

### Complete Lab Deliverables
The file `LAB_DELIVERABLES_DOCUMENTATION.txt` contains:
- Complete answers for all 4 labs
- Cost analysis and calculations  
- Assessment questions with full responses
- Timing and performance measurements
- Best practices and production recommendations

### Key Learning Outcomes

#### Lab 1: RDS Fundamentals
- MySQL vs PostgreSQL setup differences
- Connection methods and client tools
- Basic database operations
- Cost estimation techniques

#### Lab 2: High Availability  
- Multi-AZ deployment process (10-15 minutes)
- Failover testing (60-120 seconds downtime)
- Cost impact (~2x instance pricing)
- Connection endpoint transparency

#### Lab 3: Read Scaling
- Local replication lag: <1 second
- Cross-region replication lag: 2-5 seconds  
- Read replica promotion for disaster recovery
- Geographic distribution strategies

#### Lab 4: Backup & Recovery
- Point-in-time recovery capabilities
- Manual snapshot vs automated backup differences
- Recovery time objectives (20-30 minutes)
- Data protection best practices

### Cost Summary
- Lab 1 (MySQL + PostgreSQL): ~$1.00/day
- Lab 2 (Multi-AZ addition): ~$0.41/day  
- Lab 3 (Read replicas): ~$0.82/day
- Lab 4 (Backup storage): ~$0.05/day
- **Total daily cost: ~$2.28/day**

## Lab Screenshots

Visual evidence of completed lab work is available in `RA-RDS-Screenshots/`:

### Lab 1: RDS Instance Creation and Basic Operations
- `01 showing ra-mysql-lab1 RDS Mysql instance.png` - MySQL RDS instance creation
- `02 showing ra-postgres-lab1 RDS Postgres instance.png` - PostgreSQL RDS instance creation  
- `03 queries run on ra-mysql-lab1 RDS Mysql instance.png` - MySQL basic operations
- `04 queries run on ra-postgres-lab1 RDS Postgres instance.png` - PostgreSQL basic operations

### Lab 2: Multi-AZ Deployment and Failover Testing
- `05 showing multi-az configuration of ra-mysql-lab1 instance.png` - Multi-AZ configuration
- `06 showing the current region and az for ra-mysql-lab1 instance.png` - Primary AZ identification
- `07 showing a change in the az of the primary instance of the ra-mysql-lab1 instance.png` - Failover AZ change

### Lab 3: Read Replicas and Performance Scaling
- `08 showing local read replica of ra-mysql-lab1 instance.png` - Local read replica creation
- `09 showing successful read and failed write of ra-mysql-replica-local instance.png` - Read-only verification (local)
- `10 show regional read replica of ra-mysql-lab1 instance.png` - Cross-region read replica creation
- `11 showing successful read and failed write of ra-mysql-replica-west instance.png` - Read-only verification (cross-region)
- `12 showing replication lag based on write on ra-mysql-lab1 and read on ra-mysql-replica-local instances.png` - Replication lag testing
- `13 showing promoted ra-mysql-replica-local RDS instance.png` - Read replica promotion
- `14 showing successful read and write of ra-mysql-replica-local instance.png` - Post-promotion write capability

### Lab 4: Automated Backups and Point-in-Time Recovery
- `15 showing backup configuration settings for ra-mysql-lab1 instance.png` - Backup configuration
- `16 showing data of ra-mysql-lab1 before and after snapshot.png` - Data before/after snapshot
- `17 showing data in the ra-mysql-restored instance having backedup data.png` - Successful point-in-time recovery

## Production Recommendations

Based on lab findings:

### Instance Sizing
- Start with `db.t3.micro` for development/testing
- Use `db.t3.small` or larger for production workloads
- Monitor performance metrics to right-size instances

### High Availability
- **Always enable Multi-AZ for production databases**
- Expect ~2x cost increase but minimal downtime (60-120 seconds)
- Test failover procedures during maintenance windows

### Read Scaling
- Implement read replicas for read-heavy applications
- Local replicas for performance, cross-region for disaster recovery
- Monitor replication lag and promote replicas when needed

### Backup Strategy
- Use 14-day retention for automated backups
- Create manual snapshots before major changes
- Test point-in-time recovery procedures regularly
- Budget for backup storage costs

### Security Best Practices
- Use private subnets for production RDS instances
- Implement least-privilege database access
- Enable encryption at rest and in transit
- Use AWS Secrets Manager for credential management
- Configure appropriate security groups (restrict to application subnets)

### Monitoring & Optimization
- Enable Enhanced Monitoring for production workloads
- Use Performance Insights for query performance analysis
- Set up CloudWatch alarms for key metrics
- Implement automated scaling policies where applicable

## Files Included

- **Docker Environment:** Complete container setup for RDS testing
- **SQL Scripts:** Ready-to-use queries for all four labs  
- **Documentation:** Complete lab deliverables and answers
- **Screenshots:** Visual evidence of lab completion (RA-RDS-Screenshots/)
- **Final Report:** PDF summary of all lab activities

---

**Student:** RA  
**Completion Date:** September 1, 2025  
**Total Lab Duration:** 4-5 hours across all labs  

This repository represents a complete AWS RDS learning experience with practical hands-on labs, comprehensive documentation, and ready-to-use testing environment.