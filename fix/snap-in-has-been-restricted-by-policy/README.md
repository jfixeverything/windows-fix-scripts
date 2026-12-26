# Fix Snap-in Has Been Restricted by Policy (Device Manager)

A policy value blocks every management console snap-in, so Device Manager, Services and Disk Management refuse to open. Remove the value in Registry Editor, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/snap-in-has-been-restricted-by-policy/

## Files

- [`fix-mmc.bat`](fix-mmc.bat): the file that does the job. Double-click it.
- [`undo-mmc.bat`](undo-mmc.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/snap-in-has-been-restricted-by-policy/)).
3. Double-click `fix-mmc.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-mmc.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
