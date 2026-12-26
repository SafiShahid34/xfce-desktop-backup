#!/usr/bin/env bash
# Takes a snapshot of my Xfce look and backs it up to my file server.
#
#   xfwm4          Windows: title bars, borders, buttons, snapping
#   xfce4-panel    Taskbars: size, color, position, what's on them
#   xfce4-desktop  Desktop: wallpaper and desktop icons
#   xsettings      Overall look: theme, icons, fonts
#
# Usage: ./backup-look.sh

# Name for this snapshot
snapshot="snapshot_$(date +%Y-%m-%d_%I-%M%p)"

# Where things are
live="$HOME/.config/xfce4/xfconf/xfce-perchannel-xml"   # standard Xfce path, don't change
backup="$HOME/Backups/xfce-snapshots"                   # example path
scripts="$HOME/Scripts/xfce"                            # example path
server="smb://192.0.2.10/share"                         # example address
vault="$server/Backups/Linux%20Desktop/snapshots"       # example path

# 1. Make a new folder for this snapshot
mkdir -p "$backup"
mkdir "$backup/$snapshot" || { echo "Wait a minute and try again"; exit 1; }

# 2. Copy the live settings into it
for name in xfwm4 xfce4-panel xfce4-desktop xsettings; do
    cp "$live/$name.xml" "$backup/$snapshot/"
done

# 3. Add the date to each file
bash "$scripts/AppendDT.sh" "$backup/$snapshot" || exit 1
echo "Saved to: $backup/$snapshot"

# 4. Not connected to the file server? Ask for the login in a pop-up
if ! gio info "$server" >/dev/null 2>&1; then
    login="$(zenity --password --username --title="File server login")"
    printf '%s\nWORKGROUP\n%s\n' "${login%%|*}" "${login#*|}" |
        timeout 20 gio mount "$server" >/dev/null 2>&1
    unset login
fi

# 5. Copy the snapshot to the Vault
gio info "$vault" >/dev/null 2>&1 || gio mkdir "$vault"
gio mkdir "$vault/$snapshot" &&
gio copy "$backup/$snapshot"/*.xml "$vault/$snapshot/" ||
    { echo "Not sent, but the local copy is safe"
      notify-send "Look backup" "Saved here, but NOT sent to the Vault"
      exit 1; }
echo "Sent to Vault: XFsnapshots/$snapshot"
notify-send "Look backup" "Saved and sent to the Vault"