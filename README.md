# server-health-monitor
Automatisierter System- und Dienst-Healthcheck für Ubuntu Server (CPU, RAM, Disk, systemd)

## Funktionen
- **Festplatten-Monitoring:** Überwacht die Root-Partition (`/`) und warnt ab 80 % Auslastung (`df`)
- **RAM-Monitoring:** Berechnet den aktuellen Arbeitsspeicherverbrauch und warnt ab 85 % Auslastung (`free`)
- **CPU-Load:** Protokolliert den 1-Minuten-Lastdurchschnitt aus `/proc/loadavg`
- **Dienst-Überwachung:** Prüft über `systemd` (`systemctl is-active`), ob kritische Dienste (`ssh`, `fail2ban`) aktiv laufen
- **Logging & Zeitsteuerung:** Schreibt alle Ergebnisse mit Zeitstempel nach `/var/log/server-health.log` (alle 15 Minuten per Cronjob)

## Verwendung
```bash
git clone https://github.com/yilmaz-akalin/server-health-monitor.git
cd server-health-monitor
chmod +x healthcheck.sh
sudo ./healthcheck.sh
```

## Automatisierung (Cronjob)
```text
*/15 * * * * /home/yilmaz/server-health-monitor/healthcheck.sh
```
