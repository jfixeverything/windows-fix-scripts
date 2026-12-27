# "Change a Password" Missing From the Ctrl+Alt+Del Screen (Windows 10/11, 2 Ways)

You press Ctrl+Alt+Del to change your password, and the screen shows Lock, Switch user, Sign out and Task Manager, but Change a password is not there. A policy value, DisableChangePassword, removes that option. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/change-password-option-missing/

## Files

- [`restore-change-password.bat`](restore-change-password.bat): the file that does the job. Double-click it.
- [`undo-restore-change-password.bat`](undo-restore-change-password.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/change-password-option-missing/)).
3. Double-click `restore-change-password.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restore-change-password.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
