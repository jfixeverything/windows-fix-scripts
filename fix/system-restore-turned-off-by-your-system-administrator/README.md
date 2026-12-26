# Fix: System Restore Turned Off by Your System Administrator

Two policy values, DisableSR and DisableConfig, switch System Restore off and grey out its settings. Delete them in Registry Editor, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/system-restore-turned-off-by-your-system-administrator/

## Files

- [`fix-systemrestore.bat`](fix-systemrestore.bat): the file that does the job. Double-click it.
- [`undo-systemrestore.bat`](undo-systemrestore.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/system-restore-turned-off-by-your-system-administrator/)).
3. Double-click `fix-systemrestore.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-systemrestore.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
