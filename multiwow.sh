#!/bin/bash
wowPath="$(pwd)/WoW.exe"

if [ ! -f "$wowPath" ]; then
    echo "Error: WoW.exe not found in current directory."
    exit 1
fi

basePrefix="$HOME/.tmp_wowprefixes"
mkdir -p "$basePrefix"

prefixId=$(date +%s%N)
export WINEPREFIX="$basePrefix/wowprefix_${prefixId}"

echo "Launching WoW.exe with isolated WINEPREFIX=$WINEPREFIX"
wine "$wowPath" &

PID=$!
wait $PID
rm -rf "$WINEPREFIX"