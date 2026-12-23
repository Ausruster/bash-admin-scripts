#!/bin/bash
behalten=7
logdatum=$(date +%F_%T)
log="/home/gemmi/backups/backup.log"
loechen() {
oldest=$(ls -t "$ziel/${name}_"*.tar.gz | tail -n +$(("$behalten" + 1)))
	for alt in $oldest; do
		rm -f "$alt"
		erfolg "Altes Backup gelöscht $(basename "$alt")"
		
done
}

fehler() {
	echo "[$logdatum] Fehler $1" | tee -a  "$log"
	if [ -n "$2" ]; then
		echo "$2"
	fi
	exit 1
}
erfolg() {
	echo "[$logdatum] $1" | tee -a "$log"

}
pruefe_eingabe() {
	if [ -z "$1" ]; then
		fehler "Bitte den Ordner angeben der gesichert werden soll" "Beispiel: sudo ./backup.sh /opt/minecraft/world"
	fi

	if [ ! -d "$1" ]; then
		fehler "der Ordner $1 existiert nicht, prüfe auf Tippfehler!"
	fi
}

erstelle_backup() {
datum=$(date +%F_%H-%M)
eltern=$(dirname "$1")
name=$(basename "$1")
spiel=$(basename "$eltern")
ziel="/home/gemmi/backups/$spiel"
archive="$ziel/${name}_$datum.tar.gz"
archivename=$(basename "$archive")
mkdir -p "$ziel"
if tar -czf "$archive" -C "$eltern" "$name"; then
	chmod 700 "$archive"
	size=$(du -h "$archive" | awk '{print $1}')
	erfolg "Backup erfolgreich: $archivename mit größe: $size"
	loechen
else
	rm -f "$archive"
	fehler "FEHLER: Backup fehlgeschlagen!"
	
fi 
}

pruefe_eingabe "$1"
erstelle_backup "$1"
