#!/bin/bash
echo "=== Сетевые интерфейсы ==="
ip -br addr show
echo ""
echo "=== Маршруты ==="
ip route show
echo ""
echo "=== Проверка usb0 ==="
if ip link show usb0 >/dev/null 2>&1; then
    echo "Интерфейс usb0 существует"
    sudo ethtool usb0 | grep -E "(Link|Speed)"
else
    echo "Интерфейс usb0 не найден!"
fi