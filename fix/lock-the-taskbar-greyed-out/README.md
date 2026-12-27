# "Lock the Taskbar" Greyed Out: Cannot Move or Resize the Taskbar (Windows 10, 2 Ways)

You want to move the taskbar to another edge of the screen or make it taller, but it will not budge, and in the taskbar menu and in Settings the option Lock the taskbar is greyed out, so you cannot unlock it. A policy value, LockTaskbar, keeps the taskbar locked. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/lock-the-taskbar-greyed-out/

## Files

- [`unlock-taskbar-setting.bat`](unlock-taskbar-setting.bat): the file that does the job. Double-click it.
- [`undo-unlock-taskbar-setting.bat`](undo-unlock-taskbar-setting.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/lock-the-taskbar-greyed-out/)).
3. Double-click `unlock-taskbar-setting.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-unlock-taskbar-setting.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
