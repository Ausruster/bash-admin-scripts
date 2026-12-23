#!/bin/bash
if [ -z "$1" ]; then
	echo "Fehler: Bitte Ordner angeben!"
	echo "Beispiel: /opt/minecraft"
	exit 1
fi
if [ ! -d "$1" ]; then
	echo "Der Ordner $1 existiert nicht"
	echo "Bitte auf schreibweise prüfen"
	exit 1
fi 

platzfresser=$(du -h --max-depth=1 "$1" 2>/dev/null | sort -hr |tail -n +2 | head -n 5)
echo "Die größten Platzfresser sind:"
echo "$platzfresser"
