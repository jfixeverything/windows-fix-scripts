# How to Check a Drive for Errors With chkdsk in Windows

Check a drive for file system errors with chkdsk: the read-only check by hand in an administrator Command Prompt, or a script that gives the result in one line and saves the full report. Nothing is repaired without you.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/check-a-drive-for-errors-with-chkdsk/

## Files

- [`disk-check.bat`](disk-check.bat): the file that does the job. Double-click it.
- [`undo-disk-check.bat`](undo-disk-check.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/check-a-drive-for-errors-with-chkdsk/)).
3. Double-click `disk-check.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-disk-check.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
