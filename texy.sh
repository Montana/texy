#!/bin/bash

GAMERTAG="Texy"
ENCODED_GAMERTAG=$(echo "$GAMERTAG" | sed 's/ /%20/g')

echo "========================================"
echo "Halo 2 Stats Lookup for: $GAMERTAG"
echo "========================================"

echo -e "\n[1] Wayback Machine (Archived Bungie.net)"
WAYBACK_CDX="https://web.archive.org/cdx/search/cdx?url=http://halo.bungie.net/stats/playerstatshalo2.aspx?player=${ENCODED_GAMERTAG}&output=json"
SNAPSHOTS=$(curl -s "$WAYBACK_CDX" | grep -v "^\[" | wc -l)

if [ "$SNAPSHOTS" -gt 0 ]; then
    LATEST=$(curl -s "$WAYBACK_CDX" | tail -1 | jq -r '.[1]' 2>/dev/null)
    if [ -n "$LATEST" ] && [ "$LATEST" != "null" ]; then
        echo "Found $SNAPSHOTS snapshots"
        echo "https://web.archive.org/web/${LATEST}/http://halo.bungie.net/stats/playerstatshalo2.aspx?player=${ENCODED_GAMERTAG}"
    else
        LATEST=$(curl -s "$WAYBACK_CDX" | tail -1 | cut -d'"' -f4)
        echo "Found snapshots"
        echo "https://web.archive.org/web/${LATEST}/http://halo.bungie.net/stats/playerstatshalo2.aspx?player=${ENCODED_GAMERTAG}"
    fi
else
    echo "No archived stats found"
fi

echo -e "\n[2] Halo Tracker (MCC)"
echo "https://tracker.gg/halo-mcc/profile/xbox/${ENCODED_GAMERTAG}/overview"

echo -e "\n[3] Project Cartographer"
echo "https://www.halo2.online/players/?username=${ENCODED_GAMERTAG}"

echo -e "\n[4] Halo Waypoint"
echo "https://www.halowaypoint.com/halo-mcc/players/${ENCODED_GAMERTAG}"

echo -e "\n========================================"
