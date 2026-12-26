# How to Unblock Downloaded Files in Windows 10 and 11

Remove the came-from-the-internet mark that makes Windows warn about a downloaded file, through the file's Properties or for a whole folder at once with a small script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/unblock-downloaded-files/

## Files

- [`unblock-files.bat`](unblock-files.bat): the file that does the job. Double-click it.
- [`undo-unblock-files.bat`](undo-unblock-files.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/unblock-downloaded-files/)).
3. Double-click `unblock-files.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-unblock-files.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
