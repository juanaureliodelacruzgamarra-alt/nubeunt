#!/bin/bash
BACKUP_DIR="$HOME/backups/db"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
BACKUP_FILE="$BACKUP_DIR/thorax_db_$TIMESTAMP.sql.gz"
mkdir -p $BACKUP_DIR
docker compose -f $HOME/NUBEUNT/docker-compose.yml exec -T db pg_dump -U thorax_user thorax_db | gzip > $BACKUP_FILE
if [ -f "$BACKUP_FILE" ] && [ -s "$BACKUP_FILE" ]; then
    echo "[$(date)] OK: $BACKUP_FILE ($(du -h $BACKUP_FILE | cut -f1))"
else
    echo "[$(date)] ERROR: Backup fallo" >&2
    exit 1
fi
find $BACKUP_DIR -name "thorax_db_*.sql.gz" -mtime +30 -delete
