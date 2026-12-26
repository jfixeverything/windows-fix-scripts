# How to Back Up Your Drivers Before Reinstalling Windows

Save every third-party driver of your PC into one folder before you reinstall Windows, with one DISM command or with a small script, and see how to put them back.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/back-up-drivers-before-reinstalling-windows/

## Files

- [`backup-drivers.bat`](backup-drivers.bat): the file that does the job. Double-click it.
- [`undo-backup-drivers.bat`](undo-backup-drivers.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/back-up-drivers-before-reinstalling-windows/)).
3. Double-click `backup-drivers.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-backup-drivers.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
