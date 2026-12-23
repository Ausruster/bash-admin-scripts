#!/bin/bash
if [ -z "$1" ]; then
	echo "Kein Dienst angegeben"
	echo "Beispiel ./dienstcheck.sh cron"
	exit 1
fi
counter=0
for dienst in "$@"; do
status=$(systemctl is-active "$dienst")

if ! systemctl cat "$dienst" &>/dev/null; then
	echo "Dienst $dienst nicht gefunden"
	continue
fi  

if [ "$status" = "active" ]; then
	echo "$dienst läuft"	
	counter=$((counter + 1))
else
	echo "$dienst läuft nicht"
fi
done

if [ $counter = 1 ]; then
	echo "Es läuft $counter Dienst von $#."
else
	echo "Es laufen $counter Dienste von $#."
fi
