#!/bin/bash
echo "=== LogSys Lab Paigaldus ==="
echo ""

# 1. Paigalda rsyslog
echo "1. Paigaldan rsyslog..."
sudo apt update > /dev/null 2>&1
sudo apt install -y rsyslog > /dev/null 2>&1

# 2. Loo kaustad
echo "2. Loon kaustad..."
sudo mkdir -p /var/log/remoteserver
sudo mkdir -p /var/log/originallogs
sudo mkdir -p /var/spool/rsyslog/server
sudo mkdir -p /var/spool/rsyslog/client
sudo chmod 755 /var/log/remoteserver /var/log/originallogs
sudo chown -R syslog:adm /var/log/remoteserver /var/log/originallogs /var/spool/rsyslog/

# 3. Kopeeri konfiguratsioonifailid
echo "3. Seadistan rsyslog..."
sudo cp -f configs/rsyslog-server.conf /etc/rsyslog.conf
sudo cp -f configs/server.conf /etc/rsyslog.d/
sudo cp -f configs/client.conf /etc/rsyslog.d/
sudo cp -f configs/rsyslog-client.conf /etc/

# 4. Loo systemd teenused
echo "4. Loon systemd teenused..."
sudo cp -f configs/rsyslog-server.service /etc/systemd/system/
sudo cp -f configs/rsyslog-client.service /etc/systemd/system/
sudo systemctl daemon-reload > /dev/null 2>&1

# 5. Taaskäivita rsyslog
echo "5. Käivitan teenused..."
sudo systemctl stop rsyslog > /dev/null 2>&1 || true
sudo systemctl start rsyslog-server
sudo systemctl enable rsyslog-server > /dev/null 2>&1
sudo systemctl start rsyslog-client
sudo systemctl enable rsyslog-client > /dev/null 2>&1

echo ""
echo "✅ Paigaldus lõpetatud!"
echo "📊 Kontrolli: ./check_install.sh"
echo "🎮 Testi: ./test_logging.sh"
