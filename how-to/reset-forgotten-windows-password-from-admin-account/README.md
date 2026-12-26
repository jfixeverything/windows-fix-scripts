# Reset a Forgotten Windows Password From an Admin Account

Give a local Windows account a new password when the old one is forgotten, from another account that is an administrator on the same PC, with one command or with a small script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/reset-forgotten-windows-password-from-admin-account/

## Files

- [`reset-password.bat`](reset-password.bat): the file that does the job. Double-click it.
- [`undo-reset-password.bat`](undo-reset-password.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/reset-forgotten-windows-password-from-admin-account/)).
3. Double-click `reset-password.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-reset-password.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
