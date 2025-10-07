#!/bin/bash
# Команды для восстановления структуры дверного модуля

# Папки
mkdir -p door_management_files/door_configuration
mkdir -p door_management_files/door_map
mkdir -p door_management_files/door_logs

find door_management_files -maxdepth 1 -name "*.conf" -exec mv {} door_management_files/door_configuration/ \;
find door_management_files -maxdepth 1 -name "*.log" -exec mv {} door_management_files/door_logs/ \;
mv door_management_files/door_map_1.1 door_management_files/door_map/

for i in {22..30}; do
  echo "DOOR $i CONFIGURATION

STATUS: CLOSED" > door_management_files/door_configuration/door_$i.conf
done
rm door_4.log door_5.log door_6.log door_7.log door_8.log door_9.log door_10.log door_11.log door_12.log door_13.log door_14.log door_15.log door_16.log
for i in {17..20}; do
  echo "DOOR $i CONFIGURATION

STATUS: CLOSED" > "door_management_files/door_configuration/door_$i.conf"
done


