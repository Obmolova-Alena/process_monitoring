Для выполнения:

sudo cp process_monitoring.sh /usr/local/bin/
sudo chmod +x /usr/local/bin/process_monitoring.sh

sudo cp launch_script_monitoring.service /etc/systemd/system/
sudo cp monitoringprocess_minute.timer /etc/systemd/system/

Перезагружаем systemd
systemctl daemon-reload

Запуск
systemctl start launch_script_monitoring.service
systemctl start monitoringprocess_minute.timer

Добавить автозагрузку
systemctl enable launch_script_monitoring.service
systemctl enable monitoringprocess_minute.timer


Так как чтобы создать файл /var/log/monitoring.log, требуется права sudo рекомендуется изначально

sudo touch /var/log/monitoring.log
chmod +x 644 /var/log/monitoring.log
