# Taskbar Buttons Will Not Combine: Every Window Gets Its Own Button, Setting Ignored (Windows 10, 2 Ways)

Every open window takes its own wide button on the taskbar, so a few browser and folder windows fill it up. In Settings, under Personalization, Taskbar, Combine taskbar buttons is set to Always, hide labels, but nothing changes. A policy value, NoTaskGrouping, forbids the taskbar from grouping windows. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/taskbar-buttons-not-grouping/

## Files

- [`allow-taskbar-grouping.bat`](allow-taskbar-grouping.bat): the file that does the job. Double-click it.
- [`undo-allow-taskbar-grouping.bat`](undo-allow-taskbar-grouping.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/taskbar-buttons-not-grouping/)).
3. Double-click `allow-taskbar-grouping.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-taskbar-grouping.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
