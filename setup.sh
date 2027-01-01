#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"
groupadd "sales$N" 2>/dev/null || echo "Group sales$N already exists"
groupadd "hr$N" 2>/dev/null || echo "Group hr$N already exists"

# Create users safely
for u in "ali$N" "sara$N" "omar$N" "zara$N"; do
    if id "$u" &>/dev/null; then
        echo "User $u already exists"
    else
        useradd -m "$u"
        echo "Created user $u"
    fi
done
usermod -aG "sales$N" "ali$N"
usermod -aG "sales$N" "sara$N"
usermod -aG "hr$N" "omar$N"
usermod -aG "hr$N" "zara$N"
mkdir -p "/srv/sales$N" "/srv/hr$N"
chown "root:sales$N" "/srv/sales$N"
chmod 2770 "/srv/sales$N"

chown "root:hr$N" "/srv/hr$N"
chmod 2770 "/srv/hr$N"

mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

echo "Setup complete for N=$N"
