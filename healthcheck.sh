#!/bin/bash
# Automatisierter System- und Dienst-Healthcheck für Ubuntu Server

LOG_FILE="/var/log/server-health.log"
DISK_THRESHOLD=80
RAM_THRESHOLD=85
SERVICES=("ssh" "fail2ban")

log_msg() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log_msg "=== Starte System-Healthcheck ==="

# 1. Festplattenbelegung prüfen (Root-Partition /)
DISK_USAGE=$(df / | awk 'NR==2 {gsub("%",""); print $5}')
if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    log_msg "WARNUNG: Festplattenauslastung liegt bei ${DISK_USAGE}% (Schwellenwert: ${DISK_THRESHOLD}%)"
else
    log_msg "OK: Festplattenauslastung bei ${DISK_USAGE}%"
fi

# 2. RAM-Auslastung prüfen
RAM_USAGE=$(free | awk '/Mem:/ {printf("%.0f", $3/$2 * 100)}')
if [ "$RAM_USAGE" -ge "$RAM_THRESHOLD" ]; then
    log_msg "WARNUNG: RAM-Auslastung liegt bei ${RAM_USAGE}% (Schwellenwert: ${RAM_THRESHOLD}%)"
else
    log_msg "OK: RAM-Auslastung bei ${RAM_USAGE}%"
fi

# 3. CPU-Load (1-Minuten-Durchschnitt) auslesen
CPU_LOAD=$(awk '{print $1}' /proc/loadavg)
log_msg "INFO: CPU-Load (1 min): ${CPU_LOAD}"

# 4. Kritische Systemdienste prüfen
for SERVICE in "${SERVICES[@]}"; do
    if systemctl is-active --quiet "$SERVICE"; then
        log_msg "OK: Dienst '${SERVICE}' läuft"
    else
        log_msg "KRITISCH: Dienst '${SERVICE}' ist NICHT aktiv!"
    fi
done

log_msg "=== Healthcheck abgeschlossen ==="
