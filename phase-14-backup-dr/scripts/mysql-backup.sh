#!/bin/bash
set -euo pipefail

PROJECT_DIR="$HOME/enterprise-devops-project"
BACKUP_DIR="$PROJECT_DIR/phase-14-backup-dr/backups"
ENV_FILE="$PROJECT_DIR/phase-14-backup-dr/.env"

BUCKET="enterprise-devops-backups-922156665774-us-east-1"
TIMESTAMP=$(date -u +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="mysql-enterprise-db-${TIMESTAMP}.sql.gz"

mkdir -p "$BACKUP_DIR"

if [[ ! -f "$ENV_FILE" ]]; then
    echo "ERROR: Environment file missing"
    exit 1
fi

echo "Starting MySQL backup..."

docker exec enterprise-mysql sh -c \
'exec mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" --single-transaction --routines --triggers enterprise_db' \
| gzip > "$BACKUP_DIR/$BACKUP_FILE"

if [[ ! -s "$BACKUP_DIR/$BACKUP_FILE" ]]; then
    echo "ERROR: Backup file is empty"
    exit 1
fi

echo "Uploading backup to S3..."

aws s3 cp "$BACKUP_DIR/$BACKUP_FILE" \
"s3://$BUCKET/mysql/$BACKUP_FILE" \
--sse AES256

aws s3api head-object \
--bucket "$BUCKET" \
--key "mysql/$BACKUP_FILE" >/dev/null

echo "SUCCESS: Backup uploaded and verified!"
echo "File: $BACKUP_FILE"

find "$BACKUP_DIR" -type f -name '*.sql.gz' -mtime +7 -delete

echo "Backup completed."
