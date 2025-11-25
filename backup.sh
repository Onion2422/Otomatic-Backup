SOURCE_DIR="important_data"
DEST_DIR="otomatic_backup"

TIMESTAMP=$(date + "%Y-%m-%d_%H-%S")

BACKUP_NAME="backup_$TIMESTAMP.tar.gz"

echo "Memulai proses backup..."

tar -czf "$DEST_DIR/$BACKUP_NAME" "$SOURCE_DIR"

if [$? eq 0]; then
   echo "Backup berhasil! File disimpan sebagai $DEST_DIR/$BACKUP_NAME"

else
  echo "Backup gagal!"
fi

