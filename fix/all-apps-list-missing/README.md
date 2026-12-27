# All Apps List Missing From the Start Menu: Only Tiles Left, Setting Greyed Out (Windows 10, 2 Ways)

You open the Start menu and the alphabetical list of all your programs is gone; only the tiles are left. In Settings, the switch Show app list in Start menu is greyed out. A policy value, NoStartMenuMorePrograms, removes the list. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/all-apps-list-missing/

## Files

- [`restore-all-apps-list.bat`](restore-all-apps-list.bat): the file that does the job. Double-click it.
- [`undo-restore-all-apps-list.bat`](undo-restore-all-apps-list.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/all-apps-list-missing/)).
3. Double-click `restore-all-apps-list.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restore-all-apps-list.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
