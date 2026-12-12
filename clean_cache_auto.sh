#!/bin/bash

LOG_FILE=~/Documents/shell_learn/clean_cache_auto.log
mkdir -p "$(dirname "$LOG_FILE")"

exec > >(tee -a "$LOG_FILE" | systemd-cat -t cleanup-script) 2>&1
echo "=== Автоочистка: $(date) ==="

echo "--- До очистки ---"
df -h "$HOME" | tail -1
df -h / | tail -1

# 1. Кэш pacman (оставляем 1 версию каждого пакета, чтобы не ломать откаты)
echo "--- paccache ---"
paccache -r -v

# 2. Пакеты-сироты — удаляем без вопросов
SIROTS=$(pacman -Qdtq 2>/dev/null)
if [[ -z "$SIROTS" ]]; then
  echo "--- Сирот нет ---"
else
  echo "--- Удаляем сирот: ---"
  echo "$SIROTS"
  # shellcheck disable=SC2086
  sudo pacman -Rns --noconfirm $SIROTS
fi

echo "--- После очистки ---"
df -h "$HOME" | tail -1
df -h / | tail -1
echo "=== Готово ==="
echo "                                  "
echo "-----------------------------------------------------------------------------------------------------------------"
