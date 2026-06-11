# Automated Backup System

## Overview

A Bash-based backup automation project that creates compressed backups of a source directory, maintains backup retention policies, logs execution details, and runs automatically using cron jobs.

## Features

* Automated backup creation
* Gzip compression using tar
* Timestamp-based backup filenames
* Backup retention policy (delete backups older than 7 days)
* Execution logging
* Cron job automation
* Error handling using exit codes

## Project Structure

```text
backup-project/
├── backup.sh
├── source/
├── backups/
├── backup-logs/
└── restore/
```

## Technologies Used

* Linux
* Bash Scripting
* Cron
* tar
* gzip
* find

## How It Works

1. Creates a compressed backup of the source directory.
2. Stores the backup with a timestamp.
3. Logs execution details.
4. Searches for backups older than 7 days.
5. Deletes outdated backups automatically.

## Cron Configuration

```cron
*/5 * * * * /home/ubuntu/bash-projects/backup-project/backup.sh
```

## Sample Output

```text
Backup Created Successfully at 2026-06-11 14:55:01
Searching for backups older than 7 days...
Deleting backups older than 7 days...
Cleanup Completed
```

