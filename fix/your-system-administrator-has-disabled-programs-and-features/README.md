# Your System Administrator Has Disabled Programs and Features

A policy value hides the list of installed programs, so you cannot uninstall anything from Control Panel. Remove the value in Registry Editor, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/your-system-administrator-has-disabled-programs-and-features/

## Files

- [`fix-programs.bat`](fix-programs.bat): the file that does the job. Double-click it.
- [`undo-programs.bat`](undo-programs.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/your-system-administrator-has-disabled-programs-and-features/)).
3. Double-click `fix-programs.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-programs.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
