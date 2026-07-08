#!/bin/bash

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

docker exec booking-db pg_dump -U admin bookings > backup_${TIMESTAMP}.sql

echo "Backup completed: backup_${TIMESTAMP}.sql"