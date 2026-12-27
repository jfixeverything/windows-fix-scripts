# "Sync Your Settings" Greyed Out: Settings Do Not Sync Between Your PCs (Windows 10, 2 Ways)

Your theme, passwords and language settings do not follow you to your other PC. In Settings, under Accounts, Sync your settings, the Sync settings switch is off and greyed out, with a note that some settings are managed by your organization. A policy value, DisableSettingSync = 2, switches sync off. Remove it, by hand or with one script, then restart.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/sync-settings-greyed-out/

## Files

- [`enable-settings-sync.bat`](enable-settings-sync.bat): the file that does the job. Double-click it.
- [`undo-enable-settings-sync.bat`](undo-enable-settings-sync.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/sync-settings-greyed-out/)).
3. Double-click `enable-settings-sync.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-settings-sync.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
