# How to Enable the Hidden Administrator Account in Windows

Switch on the hidden built-in Administrator account of Windows as a spare key, give it a password, and switch it off again, with one command or with a small script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/enable-the-hidden-administrator-account/

## Files

- [`builtin-administrator.bat`](builtin-administrator.bat): the file that does the job. Double-click it.
- [`undo-builtin-administrator.bat`](undo-builtin-administrator.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/enable-the-hidden-administrator-account/)).
3. Double-click `builtin-administrator.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-builtin-administrator.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
