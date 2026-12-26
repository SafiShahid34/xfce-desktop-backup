#!/usr/bin/env bash
# Checks a folder for private IPs or my username before I upload it.
#
# Usage: ./NumCk.sh "/path/to/folder"

# Folder to check
folder="${1:?Tell me which folder to check}"
[ -d "$folder" ] || { echo "Folder not found: $folder"; exit 1; }

# What to look for: home network addresses, or my username
pattern="\b10\.[0-9]+\.[0-9]+\.[0-9]+|\b192\.168\.[0-9]+\.[0-9]+|\b172\.(1[6-9]|2[0-9]|3[01])\.[0-9]+\.[0-9]+|$USER"

# Search every file, including subfolders
if grep -rniIE --exclude-dir=.git "$pattern" "$folder"; then
    echo "Found something. Fix the lines above before uploading."
    exit 1
else
    echo "Clean: nothing found in $folder"
fi
