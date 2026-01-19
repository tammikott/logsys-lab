#!/bin/bash
echo "=== Logging Lab Test ==="
echo ""

# 1. Saada testlogi
echo "1. Saadan testlogi..."
logger "LogSys Lab testlogi: $(date '+%Y-%m-%d %H:%M:%S')"

# 2. Oota veidi
sleep 1

# 3. Kontrolli logifaile (kui eksisteerivad)
echo ""
echo "2. Kontrollin logifaile..."

if [ -f "/var/log/originallogs/syslog.log" ]; then
    echo "   Kliendi logid:"
    sudo tail -n 3 /var/log/originallogs/syslog.log
else
    echo "   ⚠️  /var/log/originallogs/syslog.log ei eksisteeri"
    echo "   Kas oled käivitanud setup.sh?"
fi

if [ -f "/var/log/remoteserver/syslog.log" ]; then
    echo "   Serveri logid:"
    sudo tail -n 3 /var/log/remoteserver/syslog.log
else
    echo "   ⚠️  /var/log/remoteserver/syslog.log ei eksisteeri"
    echo "   Kas oled käivitanud setup.sh?"
fi

# 4. Kontrolli teenuseid
echo ""
echo "3. Teenuste olek:"
SERVER_STATUS=$(systemctl is-active rsyslog-server 2>/dev/null || echo "not-installed")
CLIENT_STATUS=$(systemctl is-active rsyslog-client 2>/dev/null || echo "not-installed")
echo "   Server (1514): $SERVER_STATUS"
echo "   Klient (514): $CLIENT_STATUS"
