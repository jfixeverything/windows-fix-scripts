# How to Show Seconds in the Taskbar Clock on Windows 10

Windows 10 has no switch for seconds in the taskbar clock. One registry value turns them on: set it by hand in Registry Editor, or with a small script that also turns them off again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/show-seconds-in-taskbar-clock/

## Files

- [`clock-seconds.bat`](clock-seconds.bat): the file that does the job. Double-click it.
- [`undo-clock-seconds.bat`](undo-clock-seconds.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/show-seconds-in-taskbar-clock/)).
3. Double-click `clock-seconds.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-clock-seconds.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
