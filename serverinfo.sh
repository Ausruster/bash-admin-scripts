#!/bin/bash
	if [ -z "$1" ]; then
	echo "Bitte Dienst Angeben"
	echo "Beispiel ./serverinfo minecraft"
	exit 1
	fi
	if ! systemctl cat "$1" &>/dev/null; then
	echo "Dienst nicht gefunden"
	echo "Schreibweise prüfen.   - Beispiel: ./serverinfo minecraft"	
	exit 1
	fi
enabled=$(systemctl is-enabled "$1") 
active=$(systemctl is-active "$1")
pid=$(systemctl show "$1" -p MainPID --value)
log=$(journalctl -u "$1" -n 5 --no-pager)

	if [ $enabled = "enabled" ]; then 
	autostart="aktiviert"
 	else 
	autostart="inaktiv"
	fi
	if [ $active =  "active" ]; then
	aktiv="gerade eingeschaltet mit PID:$pid"
	else
	aktiv="gerade ausgeschaltet"
	fi
echo "Der Autostart ist $autostart"
echo "Der Server ist $aktiv"
echo "   "
echo "Log:"
echo "$log"

