# "Switch User" Missing From the Start Menu, Lock Screen and Ctrl+Alt+Del (Windows 10/11, 2 Ways)

Two people share one PC, but there is no way to switch between the accounts without signing out: Switch user is missing from the Ctrl+Alt+Del screen, and the other accounts are not offered in the Start menu or on the lock screen. A policy value, HideFastUserSwitching, switches fast user switching off for the whole PC. Remove it, by hand or with one script, then restart.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/switch-user-option-missing/

## Files

- [`restore-switch-user.bat`](restore-switch-user.bat): the file that does the job. Double-click it.
- [`undo-restore-switch-user.bat`](undo-restore-switch-user.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/switch-user-option-missing/)).
3. Double-click `restore-switch-user.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restore-switch-user.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
