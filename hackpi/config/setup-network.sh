#!/bin/bash
# Дополнительная настройка сети для HackPi

set -e

echo "Дополнительная настройка сети HackPi..."
echo "Текущие интерфейсы:"
ip link show

# Настройка usb0 интерфейса (если не настроен автоматически)
if ip link show usb0 >/dev/null 2>&1; then
    echo "Настройка usb0..."
    sudo ip addr add 192.168.1.1/24 dev usb0 2>/dev/null || true
    sudo ip link set usb0 up
    echo "Готово!"
else
    echo "Интерфейс usb0 не обнаружен"
fi

# Проверка
echo "Проверка конфигурации..."
ip addr show usb0 2>/dev/null || echo "usb0 не доступен"