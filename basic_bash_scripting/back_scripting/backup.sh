# Creating a bash script to perform backups of the entire server with hourly, daily, weekly, monthly, and yearly schedules involves combining various tools and techniques for backup and scheduling. Below is an example script that demonstrates how to achieve this using tar for backup and cron for scheduling:

```
#!/bin/bash

# Define backup directory
BACKUP_DIR="/path/to/backup/directory"

# Define date format for backup filenames
DATE_FORMAT="%Y-%m-%d_%H-%M-%S"

# Hourly backup
hourly_backup() {
    tar -czf "$BACKUP_DIR/hourly_backup_$(date +$DATE_FORMAT).tar.gz" /
}

# Daily backup
daily_backup() {
    tar -czf "$BACKUP_DIR/daily_backup_$(date +$DATE_FORMAT).tar.gz" /
}

# Weekly backup (on Sundays)
weekly_backup() {
    if [ "$(date +%u)" -eq 7 ]; then
        tar -czf "$BACKUP_DIR/weekly_backup_$(date +$DATE_FORMAT).tar.gz" /
    fi
}

# Monthly backup (on the 1st day of the month)
monthly_backup() {
    if [ "$(date +%d)" -eq 01 ]; then
        tar -czf "$BACKUP_DIR/monthly_backup_$(date +$DATE_FORMAT).tar.gz" /
    fi
}

# Yearly backup (on January 1st)
yearly_backup() {
    if [ "$(date +%m-%d)" = "01-01" ]; then
        tar -czf "$BACKUP_DIR/yearly_backup_$(date +$DATE_FORMAT).tar.gz" /
    fi
}

# Main function
main() {
    hourly_backup
    daily_backup
    weekly_backup
    monthly_backup
    yearly_backup
}

# Execute main function
main
This script defines functions for performing backups at different intervals: hourly, daily, weekly, monthly, and yearly. It utilizes the tar command to create compressed archive backups of the entire server (/). The backup filenames include timestamps to distinguish between different backup instances.

To schedule these backups, you can use cron, the Unix job scheduler. Edit the crontab file using the crontab -e command and add entries to schedule the script execution at desired intervals. For example:

# Hourly backup at the beginning of every hour
0 * * * * /path/to/backup_script.sh

# Daily backup at midnight (12:00 AM)
0 0 * * * /path/to/backup_script.sh

# Weekly backup on Sundays at midnight
0 0 * * 0 /path/to/backup_script.sh

# Monthly backup on the 1st day of the month at midnight
0 0 1 * * /path/to/backup_script.sh

# Yearly backup on January 1st at midnight
0 0 1 1 * /path/to/backup_script.sh

# Replace /path/to/backup_script.sh with the actual path to your backup script. These cron entries will execute the backup script at the specified intervals. Adjust the timing and frequency according to your requirements.

# Please note that performing backups of the entire server may require root privileges. Ensure that the backup script and cron jobs are set up accordingly. Additionally, always test your backup and recovery procedures to ensure their effectiveness.
