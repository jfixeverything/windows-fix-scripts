# Taskbar Thumbnail Previews Not Showing: Only Text When You Hover an App (Windows 10/11, 2 Ways)

When you hover the mouse over an open program on the taskbar, you used to get a small live picture of each window. Now there is only a line of text, so with several windows open you cannot see which is which. A policy value, TaskbarNoThumbnail, switches the taskbar thumbnails off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/taskbar-thumbnails-not-showing/

## Files

- [`enable-taskbar-previews.bat`](enable-taskbar-previews.bat): the file that does the job. Double-click it.
- [`undo-enable-taskbar-previews.bat`](undo-enable-taskbar-previews.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/taskbar-thumbnails-not-showing/)).
3. Double-click `enable-taskbar-previews.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-taskbar-previews.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
