#!/bin/bash
# quest4.sh — остановка ai_door_control.sh в Git Bash на Windows
# Используем нативную команду Windows, так как ps не видит фоновые процессы

echo "Остановка всех bash-процессов, связанных с ai_door_control.sh..."
taskkill //f //im bash.exe

echo "Процесс остановлен."