# Fix Running Scripts Is Disabled on This System in PowerShell

PowerShell refuses to run .ps1 files because the execution policy is Restricted, which is the Windows default. Allow scripts for your own account with one command, or with one script, without switching the protection off completely.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/running-scripts-is-disabled-on-this-system/

## Files

- [`fix-ps-scripts.bat`](fix-ps-scripts.bat): the file that does the job. Double-click it.
- [`undo-ps-scripts.bat`](undo-ps-scripts.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/running-scripts-is-disabled-on-this-system/)).
3. Double-click `fix-ps-scripts.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-ps-scripts.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
