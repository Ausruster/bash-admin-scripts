#!/bin/bash
for dienst in cron minecraft fakeserver; do
	active=$(systemctl is-active $dienst)
	echo "Ich prüfe jetzt Dienst: $dienst"
	echo "Dienst ist:$active"
	echo "  "
done	
