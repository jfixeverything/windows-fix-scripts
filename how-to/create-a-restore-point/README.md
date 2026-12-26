# How to Create a Restore Point in Windows 10 and 11

Make a restore point before a risky change, through System Protection or with a small script that also lifts the one-per-day limit, and see where to find it in System Restore.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/create-a-restore-point/

## Files

- [`make-restore-point.bat`](make-restore-point.bat): the file that does the job. Double-click it.
- [`undo-make-restore-point.bat`](undo-make-restore-point.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/create-a-restore-point/)).
3. Double-click `make-restore-point.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-make-restore-point.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
