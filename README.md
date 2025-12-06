# Texy

This shell script searches for Halo 2 statistics for the player "Texy" across multiple online sources.

## About

The script queries four different platforms that host or archive Halo 2 player data. The Wayback Machine is checked first for archived stats from the original Bungie.net website, which hosted official Halo 2 statistics before it was taken offline. If any snapshots exist, the script will display a direct link to view the archived stats page.

The script also generates links to Halo Tracker, which provides stats for Halo 2 as part of the Master Chief Collection. Project Cartographer, a community-run revival of Halo 2 for PC, is included as another potential data source. Finally, Halo Waypoint is checked as Microsoft's official hub for Halo game statistics.

## Usage

Simply run the script from your terminal. Make sure it has execute permissions first by running `chmod +x halo2_stats_lookup.sh` if needed. The script will output all available URLs where you can view stats for the player.

The script requires curl to be installed on your system to query the Wayback Machine API. The jq tool is optional but will provide better formatting if available.

## Customization

To search for a different player, edit the GAMERTAG variable at the top of the script. The script will automatically handle URL encoding of spaces and special characters in the gamertag.

## Background

Original Xbox Halo 2 stats are no longer actively tracked since the game's servers were shut down. However, much of this data was archived by the Wayback Machine before Bungie.net stopped hosting it. Modern Halo 2 stats primarily come from the Master Chief Collection or community-run projects that have revived the game on PC.
