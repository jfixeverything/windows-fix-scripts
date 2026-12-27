# Uninstall Option Missing in the Start Menu: Cannot Uninstall Apps by Right-Click (Windows 10/11, 2 Ways)

You right-click an app or a game in the Start menu to remove it, and the menu has Pin and More, but no Uninstall, for any app. A policy value, NoUninstallFromStart, takes the Uninstall command out of the Start menu. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/uninstall-missing-start-menu/

## Files

- [`show-start-uninstall.bat`](show-start-uninstall.bat): the file that does the job. Double-click it.
- [`undo-show-start-uninstall.bat`](undo-show-start-uninstall.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/uninstall-missing-start-menu/)).
3. Double-click `show-start-uninstall.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-start-uninstall.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
