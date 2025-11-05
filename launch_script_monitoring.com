[Unit]
Description=Запуск скрипта script.sh при запуске системы
After=network.target

[Service]
Type=simple
User=aleyna
ExecStart=/usr/local/bin/process_monitoring.sh
Restart=on-failure

[Install]
WantedBy=multi-user.target
