# bash-admin-scripts

Bash scripts for administering Linux game servers (Minecraft as a systemd service): backups with rotation, service checks and disk usage.
Written while learning Linux administration and DevOps. Script output is in German.

## Scripts

| Script | What it does |
|---|---|
| `backup.sh` | Archives a folder as `.tar.gz` into one backup folder per game, keeps the newest 7 backups, logs to a file. Runs nightly via cron. |
| `serverinfo.sh` | Shows status, autostart, PID and the last 5 log lines of a systemd service. |
| `dienstcheck.sh` | Checks one or more services and counts how many are running. |
| `alle-dienste.sh` | Prints the status of a fixed list of services. |
| `platzfresser.sh` | Lists the 5 largest subfolders of a directory. |
| `log-size.sh` | Shows the size of every server log file. |
| `hallo.sh` | First script: greeting plus folder size. |
| `funktionen-test.sh` | Practice script for Bash functions. |

## Usage

```bash
sudo ./backup.sh /opt/minecraft/world
./serverinfo.sh minecraft
./dienstcheck.sh cron minecraft
./platzfresser.sh /opt/minecraft
```

Nightly backup with cron (root crontab):

```
0 3 * * * /path/to/backup.sh /opt/minecraft/world > /dev/null 2>&1
```

## Tested on

Ubuntu 26.04 (WSL2), systemd, Bash 5
