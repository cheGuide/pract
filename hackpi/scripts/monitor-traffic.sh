#!/bin/bash
# Мониторинг сетевой активности через HackPi
echo "Мониторинг трафика на usb0..."
echo "Нажмите Ctrl+C для остановки"
echo ""
sudo tcpdump -i usb0 -n -q "port 445 or port 139 or port 53" 2>/dev/null | \
    while read line; do
        echo "[$(date +%H:%M:%S)] $line"
    done