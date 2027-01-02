# CSC 4726 Final Project: Mini Office Server

 Name: Piyush Vatwani
 Registration Number: 2312381
 Section: D
 N: 381

## Scripts

### setup.sh
Creates the team groups (`sales381`, `hr381`), team users (`ali381`, `sara381`, `omar381`, `zara381`), team shared folders (`/srv/sales381`, `/srv/hr381`) with `2770` setgid permissions so new files inherit the team group and outsiders are blocked, and a root-only `/srv/backups` folder (`700`). It is safe to run multiple times without breaking existing accounts or folders.
Command: `sudo ./setup.sh 381`

### backup.sh
Takes a team folder name as an argument, validates that the argument is provided and `/srv/<team>` exists, and creates a dated compressed archive inside `/srv/backups/<team>_YYYY-MM-DD.tar.gz`.
Command: `sudo ./backup.sh sales381`

## Cron Schedule
The following two jobs are configured in `root`'s crontab (and saved in `crontab.txt`):
* `30 2 * * * /home/piyushubuntulinuxuser/csc4726-final-2312381/backup.sh sales381`
* `30 2 * * * /home/piyushubuntulinuxuser/csc4726-final-2312381/backup.sh hr381`

`30 2 * * *` runs both backup scripts automatically every night at 2:30 AM.

## What I Would Do Differently on a Real Office Server
* Follow the 3-2-1 backup rule by keeping 3 copies on 2 different media types with 1 copy off-site (such as cloud storage) instead of keeping `/srv/backups` on the same disk.
* Configure automated monitoring and alerts so admins know immediately if a nightly backup fails.
* Use SSH key-based authentication with disabled password/root login and strict least-privilege firewall rules.
* Regularly test backup restores on a staging machine to verify backups are valid and uncorrupted.
