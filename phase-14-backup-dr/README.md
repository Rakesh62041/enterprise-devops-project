# Phase 14: Backup & Disaster Recovery

## Overview
Implemented MySQL database backup and disaster recovery using Docker,
mysqldump, AWS S3, gzip compression and Linux Cron.

## Architecture

MySQL 8.4
    |
    v
mysqldump
    |
    v
gzip compression (.sql.gz)
    |
    v
AWS S3 Bucket
    |
    v
Download Backup
    |
    v
Restore into Separate MySQL Database
    |
    v
Data Verification

## Technologies
- Docker
- MySQL 8.4
- Docker Persistent Volumes
- AWS S3
- AWS IAM Role
- AWS CLI
- Bash
- Cron

## MySQL Deployment
Container: enterprise-mysql
Database: enterprise_db
Persistent Volume: enterprise-mysql-data

MySQL is deployed without exposing port 3306 publicly.

## S3 Configuration
Bucket:
enterprise-devops-backups-922156665774-us-east-1

Backup location:
s3://enterprise-devops-backups-922156665774-us-east-1/mysql/

Server-side encryption: AES256
Bucket versioning: Enabled

## Backup Automation
Script:
scripts/mysql-backup.sh

Backup format:
mysql-enterprise-db-TIMESTAMP.sql.gz

The script:
1. Creates a MySQL database dump.
2. Compresses the dump using gzip.
3. Uploads it to AWS S3.
4. Verifies the uploaded S3 object.
5. Removes local backups older than 7 days.

## Cron Schedule
Daily at 02:00 UTC (07:30 IST).

## Disaster Recovery Test
1. Retrieved the latest backup from S3.
2. Verified gzip archive integrity.
3. Created a separate database named phase14_restore_test.
4. Restored the downloaded SQL backup.
5. Queried the restored table.

Result: SUCCESS

Verified restored record:
Phase 14 Backup and Disaster Recovery Test

## Security
- S3 bucket blocks public access.
- S3 server-side encryption enabled.
- EC2 IAM role provides S3 access.
- MySQL is not publicly exposed.
- Environment credentials are excluded from Git.
- Backup dumps are excluded from Git.

## Verification Commands

Check MySQL:
docker ps --filter name=enterprise-mysql

Check S3:
aws s3 ls s3://enterprise-devops-backups-922156665774-us-east-1/mysql/

Check Cron:
crontab -l

Check backup script:
bash -n scripts/mysql-backup.sh

## Screenshots

### 1. MySQL Deployment
![MySQL Deployment](screenshots/01-mysql-deployment.png)

### 2. S3 Backup Upload
![S3 Backup Upload](screenshots/02-s3-backup-upload.png)

### 3. Automated Cron Backup
![Cron Automation](screenshots/03-cron-automation.png)

### 4. Disaster Recovery Restore
![Restore Verification](screenshots/04-disaster-recovery-restore.png)

## Result
Phase 14 successfully demonstrates automated MySQL backups,
AWS S3 storage and database disaster recovery through a tested restore.
