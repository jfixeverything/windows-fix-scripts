# Action Center Missing: Notification Icon Gone From the Taskbar, Windows + A Does Nothing (Windows 10, 2 Ways)

The notification icon at the right end of the taskbar is gone, Windows + A opens nothing, and with it the quick buttons for Wi-Fi, Bluetooth, night light and airplane mode are out of reach. In Settings the Action Center switch is greyed out. A policy value, DisableNotificationCenter, removes it; many privacy and tweak tools set it. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/action-center-missing/

## Files

- [`restore-action-center.bat`](restore-action-center.bat): the file that does the job. Double-click it.
- [`undo-restore-action-center.bat`](undo-restore-action-center.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/action-center-missing/)).
3. Double-click `restore-action-center.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restore-action-center.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
