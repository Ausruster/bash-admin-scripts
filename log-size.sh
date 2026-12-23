#!/bin/bash

for datei in /opt/minecraft/logs/*; do
	size=$(du -h "$datei" | awk '{print $1}')
	echo "$(basename "$datei") : $size "
done
