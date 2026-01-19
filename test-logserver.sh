#!/bin/bash
echo "=== LogServer Test ==="
echo "Kuupäev: \$(date)"
echo "Kasutaja: \$(whoami)"
echo ""

# Saada testlogi
logger "LOGSYS-LAB: Testimine \$(date '+%H:%M:%S')"
echo "✓ Logi saadetud"

# Näita viimast logi
echo "Viimane logisõnum:"
tail -n 1 /var/log/syslog | grep "LOGSYS-LAB" || echo "Ei leitud"
