#!/bin/bash
# 1. создаём папку для  бэкапов, если её еще нет
mkdir -p /opt/tomcat_backups

# 2. Архивация: упаковываем папку конфигов tomcat в один архив с текущей датой
tar -czf /opt/tomcat_backups/tomcat_conf_$(date +%F).tar.gz /etc/tomcat9/

# 3. выводим красивое сообщение на экран что всё гуд
find /opt/tomcat_backups/ -type f -name "tomcat_conf_*.tar.gz" -mtime +7 -delete
 echo "Бэкап успешно создан в папке /opt/tomcat_backups!"
