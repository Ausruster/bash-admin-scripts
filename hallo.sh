#!/bin/bash
name="Gemmi"
server="Minecraft"
echo "Hallo $name, dein $server-Server ist bereit."
heute=$(date +%F)
size=$(du -sh $1 | awk '{print $1}')
echo "Dein Server ist heute, am $heute  $size groß"

