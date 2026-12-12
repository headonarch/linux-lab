#!/bin/bash

LOG_FILE=/home/headon/Documents/shell_learn/Pacman/Logs/pacman-update.log

exec > >(tee -a "$LOG_FILE" | systemd-cat -t pacman-update) 2>&1
echo "=== Обновление пакетов системы ==="

sudo pacman -Syu --noconfirm

echo "=== Готово ==="
exit 0

 

