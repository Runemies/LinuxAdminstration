Week 4 - Linux server backup and replication

IMPORTANT!
MariaDB replication is not done, because i used SQlite and not MariaDB.

Website file backup between two linux servers were succesfull and backup uses SSH and rsync.
Cron was used to run backup script every hour and it keeps two latest backups.

SERVER ENVIRONMENT

Two different ubuntuserver were used. 

| Property | Server A | Server B |
|---|---|---|
| Hostname | linuxwebserver | linuxweekk4 |
| Operating System | Ubuntu 26.04.1 LTS | Ubuntu 26.04.1 LTS |
| Role | Web server | Backup server |

Server B was created from a snapshot of Server A

SSH

SSH key was generated on server A with: ssh-keygen -t ed25519 -f ~/.ssh/backup_key
and public key was added to keyfile on server B.
Connection was tested with this command: ssh -i ~/.ssh/backup_key ubuntu@193.166.25.32
and result were passed and connection didnt need password.

RSYNC

rsync was installed on both servers A and B with: sudo apt install rsync

BACKUP

There were directories created on server B:
sudo mkdir -p /srv/backups/websites
sudo chown -R ubuntu:ubuntu /srv/backups
sudo chmod 700 /srv/backups
sudo chmod 700 /srv/backups/websites

and backups are stored in:
/srv/backups/websites/
Permisiions were checked and everything was fine.

CRON BACKUPS

used cron to backup every hour: 0 * * * * /home/ubuntu/backup_websites.sh

RESTORATION
tested with copying viikko2/index.html from server B back to A with: 
mkdir -p ~/restore-test
scp -i ~/.ssh/backup_key ubuntu@193.166.25.32:/srv/backups/websites/backup-20261122_210431/viikko2/index.html ~/restore-test/index.html
and it was compared with original with:

diff /var/www/html/viikko2/index.html ~/restore-test/index.html


