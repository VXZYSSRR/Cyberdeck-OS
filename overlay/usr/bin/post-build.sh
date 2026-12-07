#!/bin/sh
chmod +x "$1/usr/bin/deck"
sed -i 's|^ttyAMA0::respawn:.*|ttyAMA0::respawn:/usr/bin/deck|' "$1/etc/inittab"
