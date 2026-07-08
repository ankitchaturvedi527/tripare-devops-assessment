#!/bin/bash

BACKUP_FILE=$1

if [ -z "$BACKUP_FILE" ]; then
  echo "Usage: ./restore.sh backup_file.sql"
  exit 1
fi

cat "$BACKUP_FILE" | docker exec -i booking-db psql -U admin bookings

echo "Restore completed."