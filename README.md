# Xfce Desktop Backup

Bash scripts that back up my Linux Mint Xfce desktop settings, both locally and to a Samba file server on my home network.

I built these after moving from Windows to Linux Mint. I had spent time customizing my desktop and wanted a dated copy of each version that I could go back to.

## Scripts

| Script | What it does |
|---|---|
| `Backup-Look.sh` | Copies the live Xfce settings into a dated snapshot folder, then sends it to the file server |
| `AppendDT.sh` | Adds the date and time to each `.xml` file, including subfolders, and skips files already dated |
| `NumCk.sh` | Checks a folder for private IP addresses and my username before I publish it |

## How it works

1. Creates a folder named `snapshot_<date>_<time>`
2. Copies the window, taskbar, desktop and theme settings into it
3. Calls `AppendDT.sh` to timestamp each file
4. Connects to the file server, asking for a login only if needed
5. Copies the snapshot over and shows a desktop notification

If the server can't be reached, the local copy is still kept.

## Design choices

- **No stored passwords.** Credentials are entered in a pop-up and never written to the script.
- **Nothing gets overwritten.** Every snapshot has its own dated folder.
- **Small scripts with one job each,** so they can be reused separately.

## Usage

Replace the values in `<BRACKETS>` in `Backup-Look.sh`, then:

```bash
chmod +x *.sh
./Backup-Look.sh
```

## Requirements

Xfce 4, `gio` with SMB support, `zenity` and `notify-send`

## Next steps

- [ ] Restore script
