# Taskbar Toolbars Greyed Out: Cannot Add the Address, Links or Desktop Toolbar (Windows 10, 2 Ways)

You want the Desktop, Address or Links toolbar on the taskbar, or your own folder as a toolbar, but when you right-click the taskbar, Toolbars is greyed out or its entries do nothing. A policy value, TaskbarNoAddRemoveToolbar, stops toolbars from being added or removed. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/taskbar-toolbars-missing/

## Files

- [`allow-taskbar-toolbars.bat`](allow-taskbar-toolbars.bat): the file that does the job. Double-click it.
- [`undo-allow-taskbar-toolbars.bat`](undo-allow-taskbar-toolbars.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/taskbar-toolbars-missing/)).
3. Double-click `allow-taskbar-toolbars.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-taskbar-toolbars.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
