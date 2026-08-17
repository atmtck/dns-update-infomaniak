#!/bin/sh

# verifica path di esecuzione
SCRIPT_DIR=$(cd -- "$(dirname -- "$0")" && pwd)

HOSTNAME=$( cat /etc/hostname )

mkdir -p /usr/local/bin

cp "$SCRIPT_DIR"/dns-update-infomaniak /usr/local/bin/
chmod 744 /usr/local/bin/dns-update-infomaniak

cp "$SCRIPT_DIR"/dns-update-infomaniak.service "$SCRIPT_DIR"/dns-update-infomaniak.timer /etc/systemd/system/
chmod 644 /etc/systemd/system/dns-update-infomaniak.service /etc/systemd/system/dns-update-infomaniak.timer

systemctl daemon-reload
systemctl enable --now dns-update-infomaniak.timer
