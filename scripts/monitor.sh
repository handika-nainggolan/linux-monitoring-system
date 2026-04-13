#!/bin/bash

LOG_FILE=~/magang/monitoring-sistem/logs/system.log

# Daftar service (aman untuk Ubuntu)
SERVICES=("nginx")

for SERVICE in "${SERVICES[@]}"
do
    # Cek apakah service ada
    if systemctl list-unit-files | grep -q "^$SERVICE.service"; then
        
        STATUS=$(systemctl is-active $SERVICE)

        if [ "$STATUS" != "active" ]; then
            echo "$(date) - ERROR: $SERVICE is down! Restarting..." >> $LOG_FILE
            sudo systemctl restart $SERVICE

            # Optional: log tambahan
            echo "$(date) - ACTION: $SERVICE restarted successfully" >> $LOG_FILE
        else
            echo "$(date) - INFO: $SERVICE is running" >> $LOG_FILE
        fi

    else
        echo "$(date) - WARNING: $SERVICE not found on system" >> $LOG_FILE
    fi
done
