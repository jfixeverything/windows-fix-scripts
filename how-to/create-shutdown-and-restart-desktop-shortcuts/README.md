# How to Create Shut Down and Restart Desktop Shortcuts

Put one-double-click shortcuts for Shut down, Restart, Lock and Sign out on the Windows desktop, with the New Shortcut wizard or with a small script that creates all four with icons.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/create-shutdown-and-restart-desktop-shortcuts/

## Files

- [`power-shortcuts.bat`](power-shortcuts.bat): the file that does the job. Double-click it.
- [`undo-power-shortcuts.bat`](undo-power-shortcuts.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/create-shutdown-and-restart-desktop-shortcuts/)).
3. Double-click `power-shortcuts.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-power-shortcuts.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
