# Phase 14: Backup & Disaster Recovery

## Overview

This phase implements an automated MySQL database backup and disaster recovery solution using Docker, MySQL 8.4, AWS S3, Bash scripting, gzip compression, and Linux Cron.

The objective is to protect database data by creating compressed backups, securely storing them in AWS S3, automating the backup process, and verifying recovery by restoring the backup into a separate database.

## Architecture

```text
          MySQL 8.4 Database
                  |
                  v
             mysqldump
                  |
                  v
          gzip Compression
               (.sql.gz)
                  |
                  v
             AWS S3 Bucket
                  |
                  v
          Download Backup File
                  |
                  v
        Separate MySQL Database
          (Restore Testing)
                  |
                  v
           Data Verification
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Docker | MySQL container deployment |
| MySQL 8.4 | Relational database |
| Docker Volume | Persistent database storage |
| AWS S3 | Secure backup storage |
| AWS IAM Role | AWS access permissions |
| AWS CLI | S3 backup upload and download |
| Bash | Backup automation script |
| gzip | Backup compression |
| Cron | Scheduled daily backups |

## 1. MySQL Database Deployment

MySQL 8.4 was deployed inside a dedicated Docker container.

**Configuration:**

- Container: `enterprise-mysql`
- Database: `enterprise_db`
- Docker Volume: `enterprise-mysql-data`
- Image: `mysql:8.4`

A persistent Docker volume ensures database files remain available even if the container is restarted or recreated.

MySQL port 3306 is not publicly exposed.

### Screenshot 1: MySQL Deployment

![MySQL Deployment and Backup Automation](../screenshots/phase-14-01-mysql-deploy-backup-cron-automation.png)

**Explanation:**

This screenshot demonstrates the MySQL container deployment and backup environment.

It provides evidence of the running MySQL container and the backup automation configuration used in this project.

## 2. AWS S3 Backup Storage

An S3 bucket was created to store MySQL database backups.

**Bucket Name:**

`enterprise-devops-backups-922156665774-us-east-1`

**Backup Location:**

`s3://enterprise-devops-backups-922156665774-us-east-1/mysql/`

**Security Configuration:**

- Block Public Access enabled.
- Server-side encryption using AES256.
- S3 bucket versioning enabled.
- EC2 IAM Role used for AWS permissions.

The EC2 instance uploads backups directly to S3 using AWS CLI without storing AWS access keys in the project.

### Screenshot 2: AWS S3 Backup Upload

![AWS S3 Backup Upload](../screenshots/phase-14-02-s3-backup-upload.png)

**Explanation:**

This screenshot demonstrates the AWS S3 backup storage configuration and uploaded MySQL backup file.

The compressed `.sql.gz` backup is stored in the S3 bucket, providing remote backup storage outside the EC2 instance.

## 3. Automated MySQL Backup

A Bash script was created:

`phase-14-backup-dr/scripts/mysql-backup.sh`

**Backup workflow:**

1. Executes `mysqldump` against the MySQL database.
2. Uses `--single-transaction` for a consistent InnoDB backup.
3. Compresses the SQL dump using gzip.
4. Uploads the compressed backup to AWS S3.
5. Verifies the uploaded object using S3 `head-object`.
6. Removes local backup files older than seven days.

**Backup Filename Format:**

`mysql-enterprise-db-TIMESTAMP.sql.gz`

## 4. Cron-Based Backup Scheduling

Linux Cron was configured to execute the backup script automatically every day.

**Schedule:**

```cron
0 2 * * * /home/ec2-user/enterprise-devops-project/phase-14-backup-dr/scripts/mysql-backup.sh
```

Execution time:

- 02:00 UTC
- 07:30 AM IST

Backup execution logs are written to:

`/home/ec2-user/phase14-backup.log`

## 5. Disaster Recovery and Restore Testing

A disaster recovery test was performed to verify that the uploaded S3 backup could successfully recover database data.

**Recovery procedure:**

1. Retrieved the latest backup from AWS S3.
2. Downloaded the `.sql.gz` file to the EC2 instance.
3. Verified backup integrity using `gzip -t`.
4. Created a separate database named `phase14_restore_test`.
5. Restored the downloaded SQL backup.
6. Queried the restored database to verify the recovered records.

**Restored database:**

`phase14_restore_test`

**Verification result:**

The following test record was successfully recovered:

```text
id: 1

message:
Phase 14 Backup and Disaster Recovery Test
```

**Disaster Recovery Status: SUCCESS**

## 6. Security Best Practices

- MySQL is not exposed to the public internet.
- Database storage uses a persistent Docker volume.
- S3 public access is blocked.
- S3 server-side encryption is enabled.
- AWS permissions are managed through an EC2 IAM Role.
- MySQL credentials are stored in a protected `.env` file.
- `.env` and database backup files are excluded from Git.
- Backup uploads are verified after completion.

## 7. Verification Commands

**Check MySQL container:**

```bash
docker ps --filter name=enterprise-mysql
```

**Check Docker volume:**

```bash
docker volume inspect enterprise-mysql-data
```

**Check S3 backups:**

```bash
aws s3 ls s3://enterprise-devops-backups-922156665774-us-east-1/mysql/
```

**Check Cron schedule:**

```bash
crontab -l
```

**Validate backup script:**

```bash
bash -n phase-14-backup-dr/scripts/mysql-backup.sh
```

## 8. Project Result

Phase 14 successfully demonstrates an end-to-end MySQL backup and disaster recovery workflow.

The implementation includes:

- Docker-based MySQL deployment.
- Persistent database storage.
- Automated compressed database backups.
- Secure AWS S3 backup storage.
- Daily Cron scheduling.
- Backup download and integrity verification.
- Successful database restoration and data recovery.

**Final Result: Backup and Disaster Recovery Successfully Implemented and Tested.**
