#!/bin/bash
echo "=== Paigalduse Kontroll ==="
echo ""

# 1. Kontrolli kaustad
echo "1. Kaustad:"
if [ -d "/var/log/remoteserver" ]; then
    echo "   ✅ /var/log/remoteserver - eksisteerib"
else
    echo "   ❌ /var/log/remoteserver - puudub"
fi

if [ -d "/var/log/originallogs" ]; then
    echo "   ✅ /var/log/originallogs - eksisteerib"
else
    echo "   ❌ /var/log/originallogs - puudub"
fi

# 2. Kontrolli konfiguratsioonifaile
echo ""
echo "2. Konfiguratsioonifailid:"
CONFIG_FILES=(
    "/etc/rsyslog.conf"
    "/etc/rsyslog.d/server.conf"
    "/etc/rsyslog.d/client.conf"
    "/etc/systemd/system/rsyslog-server.service"
    "/etc/systemd/system/rsyslog-client.service"
)

for file in "${CONFIG_FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "   ✅ $file - eksisteerib"
    else
        echo "   ❌ $file - puudub"
    fi
done

# 3. Kontrolli teenuseid
echo ""
echo "3. Teenused:"
services=("rsyslog" "rsyslog-server" "rsyslog-client")
for service in "${services[@]}"; do
    if systemctl is-active "$service" >/dev/null 2>&1; then
        echo "   ✅ $service - aktiivne"
    elif systemctl is-enabled "$service" >/dev/null 2>&1; then
        echo "   ⚠️  $service - lubatud, kuid mitte aktiivne"
    else
        echo "   ❌ $service - pole paigaldatud"
    fi
done

# 4. Kontrolli portide kuulamist
echo ""
echo "4. Võrgukuulamine:"
if sudo ss -uln | grep -q ":514 "; then
    echo "   ✅ Port 514/UDP - kuulab"
else
    echo "   ❌ Port 514/UDP - ei kuula"
fi

if sudo ss -uln | grep -q ":1514 "; then
    echo "   ✅ Port 1514/UDP - kuulab"
else
    echo "   ❌ Port 1514/UDP - ei kuula"
fi

echo ""
echo "=== SOOVITUSED ==="
if [ ! -d "/var/log/remoteserver" ]; then
    echo "1. Käivita: sudo bash setup.sh"
fi

if ! sudo ss -uln | grep -q ":514 "; then
    echo "2. Taaskäivita: sudo systemctl restart rsyslog-client"
fi

if ! sudo ss -uln | grep -q ":1514 "; then
    echo "3. Taaskäivita: sudo systemctl restart rsyslog-server"
fi
