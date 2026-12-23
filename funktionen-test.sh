#!/bin/bash

trennlinie() {
	echo "######################################################"
}

fehler() {
	echo "FEHLER; $1"
	exit 1
}

erfolg() {
	echo "Alles OK: $1"
}
trennlinie
echo "Willkommen im Serverbericht"
trennlinie
echo "Alles läuft"
trennlinie

if [ -z "$1" ]; then
	fehler "Bitte einen Ordner angeben"
fi
if [ ! -d "$1" ]; then
	fehler "Der Ordner $1 existiert nicht"
fi

erfolg "Alles OK! Ordner: $1"
