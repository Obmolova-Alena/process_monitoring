#!/bin/bash

PROCESS="test"
URL="https://test.com/monitoring/api"
LOG_FILE="/var/log/monitoring.log"
PID_FILE="/tmp/monitoring.pid"

if [ ! -e "$PID_FILE" ]; then
    touch "$PID_FILE"
fi

PREVIOUS_PID=$(cat "$PID_FILE" 2>/dev/null)
NEW_PID=$(pgrep -x "$PROCESS")

if pgrep -x "$PROCESS" > /dev/null; then # Проверяем запущен ли процесс test
    if [ -n "$PREVIOUS_PID" ] && [ -n "$NEW_PID" ] && [ "$NEW_PID" != "$PREVIOUS_PID" ]; then # Проверка на перезапуск процесса test
        echo "$(date '+%Y-%m-%d %H:%M:%S') - Процесс был перезапущен PID $NEW_PID " >> $LOG_FILE
    fi

    echo "$NEW_PID" > "$PID_FILE"

    if ! curl -s --fail "$URL" > /dev/null; then # Проверка доступности сервера мониторинга
        echo "$(date '+%Y-%m-%d %H:%M:%S') - Cервер мониторинга не доступен" >> "$LOG_FILE"
    fi

else 
    > "$PID_FILE"
fi