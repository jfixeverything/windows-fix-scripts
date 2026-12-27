# Right-Click on Taskbar Not Working: No Menu on the Taskbar, Start Button or Clock (Windows 10/11, 2 Ways)

You right-click the taskbar to open Task Manager or the taskbar settings, and no menu appears. The same on the Start button and the clock, while right-click works fine on the desktop and in programs. So the mouse is not broken: a policy value, NoTrayContextMenu, switches the menus of the taskbar off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/taskbar-right-click-disabled/

## Files

- [`enable-taskbar-right-click.bat`](enable-taskbar-right-click.bat): the file that does the job. Double-click it.
- [`undo-enable-taskbar-right-click.bat`](undo-enable-taskbar-right-click.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/taskbar-right-click-disabled/)).
3. Double-click `enable-taskbar-right-click.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-taskbar-right-click.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
