#!/usr/bin/env bash
# Adds the date and time to each Xfce settings backup,
# including the ones in subfolders.
#
#   Before: xfwm4.xml
#   After:  xfwm4_2026-12-25_07-16PM.xml
#
# Usage: ./AppendDT.sh "/path/to/folder"

shopt -s globstar nullglob    # let ** search subfolders, do nothing if no .xml files

# Folder with the backups
folder="${1:?Tell me which folder to use}"

# Go through each .xml file, in this folder and its subfolders, and rename it
for file in "$folder"/**/*.xml; do
    # Already has a date? Skip it.
    if [[ "$file" == *_????-??-??_??-????.xml ]]; then
        continue
    fi

    saved="$(date -r "$file" +%Y-%m-%d_%I-%M%p)"    # when it was saved
    mv -nv "$file" "${file%.xml}_${saved}.xml"      # add it to the name
done
