#!/bin/bash
echo "=== LogSys Lab Monitor ==="
echo ""

# 1. Kuulavad portid
echo "📊 Kuulavad portid:"
PORTS="514 1514"
for port in $PORTS; do
    if sudo ss -uln | grep -q ":$port "; then
        echo "   ✅ Port $port/UDP - kuulab"
    else
        echo "   ❌ Port $port/UDP - ei kuula"
    fi
done

# 2. Logifailid
echo ""
echo "📈 Logifailid:"
LOG_FILES=(
    "/var/log/remoteserver/syslog.log"
    "/var/log/originallogs/syslog.log"
)

for file in "${LOG_FILES[@]}"; do
    if [ -f "$file" ]; then
        lines=$(sudo wc -l < "$file" 2>/dev/null || echo "0")
        size=$(sudo du -h "$file" 2>/dev/null | cut -f1 || echo "0B")
        echo "   📄 $file"
        echo "      Ridu: $lines | Suurus: $size"
        if [ "$lines" -gt 0 ]; then
            echo "      Viimane: $(sudo tail -1 "$file" | cut -c1-50)..."
        fi
    else
        echo "   ❌ $file - puudub"
    fi
done

# 3. Teenuste olek
echo ""
echo "🔄 Teenused:"
SERVICES="rsyslog rsyslog-server rsyslog-client"
for service in $SERVICES; do
    if systemctl is-active "$service" >/dev/null 2>&1; then
        status="✅"
    else
        status="❌"
    fi
    echo "   $status $service"
done
