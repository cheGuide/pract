#!/bin/bash
echo "=== Аудит изменений HackPi ==="
echo ""
echo "1. Правила iptables..."
sudo iptables -t nat -L -v -n
echo ""
echo "2. Сравнение с базовым состоянием..."
# Здесь должен быть diff с backup