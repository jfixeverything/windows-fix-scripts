# How to Check if Windows Is Activated: Retail, OEM or Volume

Check whether Windows is activated and which kind of licence it has: in Settings and with slmgr by hand, or with a read-only script that explains the result in plain words. Nothing is activated or changed.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/check-if-windows-is-activated/

## Files

- [`activation-check.bat`](activation-check.bat): the file that does the job. Double-click it.
- [`undo-activation-check.bat`](undo-activation-check.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/check-if-windows-is-activated/)).
3. Double-click `activation-check.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-activation-check.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
