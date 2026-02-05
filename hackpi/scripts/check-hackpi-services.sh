#!/bin/bash
for service in hackpi-responder hackpi-dnsmasq hackpi-rinetd hackpi-autorun; do
    sudo systemctl is-active $service && echo "✅ $service активен" || echo "❌ $service не активен"
done