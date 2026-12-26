# How to Restart Windows Explorer When the Taskbar Is Frozen

When the taskbar freezes, the Start button does nothing or the desktop icons vanish, restart Windows Explorer instead of the whole PC: from Task Manager, or with a small script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/restart-windows-explorer-frozen-taskbar/

## Files

- [`restart-explorer.bat`](restart-explorer.bat): the file that does the job. Double-click it.
- [`undo-restart-explorer.bat`](undo-restart-explorer.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/restart-windows-explorer-frozen-taskbar/)).
3. Double-click `restart-explorer.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restart-explorer.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
