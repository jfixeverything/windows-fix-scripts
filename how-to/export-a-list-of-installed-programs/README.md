# How to Export a List of Installed Programs in Windows

Save the full list of installed programs as a text file and an Excel table before you reinstall Windows or move to a new PC. Programs and Features has no export button; a small read-only script does it.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/export-a-list-of-installed-programs/

## Files

- [`installed-programs.bat`](installed-programs.bat): the file that does the job. Double-click it.
- [`undo-installed-programs.bat`](undo-installed-programs.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/export-a-list-of-installed-programs/)).
3. Double-click `installed-programs.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-installed-programs.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
