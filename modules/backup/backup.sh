#!/bin/bash
# 🌊 Atlantis Quantum Backup
BACKUP_DIR="/root/atlantis-backups"
DATE=$(date +%Y%m%d-%H%M%S)
mkdir -p $BACKUP_DIR
tar -czf $BACKUP_DIR/atlantis-backup-$DATE.tar.gz \
  /etc/x-ui /usr/local/x-ui/bin/config.json /usr/local/x-ui/cert 2>/dev/null
find $BACKUP_DIR -name "*.tar.gz" -mtime +30 -delete
echo "✅ بکاپ: $BACKUP_DIR/atlantis-backup-$DATE.tar.gz"
