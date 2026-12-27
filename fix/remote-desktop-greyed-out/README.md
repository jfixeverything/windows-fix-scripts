# Enable Remote Desktop Greyed Out: Cannot Turn On Remote Desktop in Settings (Windows 10/11 Pro, 2 Ways)

You want to connect to this PC from another one, but in Settings, under System, Remote Desktop, the Enable Remote Desktop switch is off and greyed out, and a red line says that some settings are managed by your organization. On your own PC there is no organization: a policy value, fDenyTSConnections = 1, refuses remote connections and locks the switch. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/remote-desktop-greyed-out/

## Files

- [`unlock-remote-desktop.bat`](unlock-remote-desktop.bat): the file that does the job. Double-click it.
- [`undo-unlock-remote-desktop.bat`](undo-unlock-remote-desktop.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/remote-desktop-greyed-out/)).
3. Double-click `unlock-remote-desktop.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-unlock-remote-desktop.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
