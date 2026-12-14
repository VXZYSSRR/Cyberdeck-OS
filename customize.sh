#!/bin/bash
set -e
apt update
DEBIAN_FRONTEND=noninteractive apt install -y \
  kali-linux-headless tmux mpv ranger cmus w3m
systemctl enable ssh
echo "deck" > /etc/hostname
mkdir -p /home/kali/.config/mpv
printf "vo=drm\nhwdec=auto\n" > /home/kali/.config/mpv/mpv.conf
chown -R 1000:1000 /home/kali/.config
