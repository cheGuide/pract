#!/bin/bash
# Дополнительная настройка сетевых параметров
# Этот скрипт может использоваться для тонкой настройки после установки

INTERFACE="usb0"
IP_ADDR="192.168.1.1"
SUBNET="255.255.255.0"

echo "Настройка интерфейса $INTERFACE..."
sudo ip addr add $IP_ADDR/$SUBNET dev $INTERFACE
sudo ip link set $INTERFACE up

# Проверка
echo "Проверка конфигурации..."
ip addr show $INTERFACE