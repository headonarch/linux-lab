# Linux Automation Lab

Учебный проект по автоматизации обслуживания Arch Linux.

## Что здесь есть:
- `clean_cache_auto.sh` — Bash-скрипт для очистки кэша pacman, удаления сирот и старых логов.
- `pacman_update.sh` - Bash-скрипт для автоматического оюновления системы 
- `systemd/` — Юниты для запуска скрипта по расписанию.
- Логирование настроено одновременно в файл и в `journald` через `systemd-cat`.

## Стек:
- Arch Linux
- Bash, systemd (timers, services)
- Git, GitHub
