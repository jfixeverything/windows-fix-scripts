# Fix: Task Manager Has Been Disabled by Your Administrator

Task Manager is blocked by one registry value, DisableTaskMgr. This guide removes it by hand in Registry Editor, then again with a small script you can read before running.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/task-manager-has-been-disabled-by-your-administrator/

## Files

- [`fix-taskmgr.bat`](fix-taskmgr.bat): the file that does the job. Double-click it.
- [`undo-taskmgr.bat`](undo-taskmgr.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/task-manager-has-been-disabled-by-your-administrator/)).
3. Double-click `fix-taskmgr.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-taskmgr.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

Video: https://youtu.be/yptsJBbpmUg

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
