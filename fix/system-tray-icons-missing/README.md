# System Tray Icons Missing: Notification Area Empty, Only the Clock Left (Windows 10/11, 2 Ways)

The whole notification area is empty: no volume, no network, no little arrow with the hidden icons, no icons of your running programs. Only the clock is left. The programs themselves still run. A policy value, NoTrayItemsDisplay, hides the notification area. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/system-tray-icons-missing/

## Files

- [`show-tray-icons.bat`](show-tray-icons.bat): the file that does the job. Double-click it.
- [`undo-show-tray-icons.bat`](undo-show-tray-icons.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/system-tray-icons-missing/)).
3. Double-click `show-tray-icons.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-tray-icons.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
