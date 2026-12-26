# God Mode in Windows 10 and 11: All Settings in One Folder

Create the so-called God Mode folder: one searchable list of more than two hundred Control Panel tasks. Make it by hand with a specially named folder, or with a small script that also removes it again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/god-mode-all-settings-folder/

## Files

- [`all-settings.bat`](all-settings.bat): the file that does the job. Double-click it.
- [`undo-all-settings.bat`](undo-all-settings.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/god-mode-all-settings-folder/)).
3. Double-click `all-settings.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-all-settings.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
