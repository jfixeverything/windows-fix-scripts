# Cannot Resize the Taskbar: Dragging the Edge Does Nothing Even When Unlocked (Windows 10, 2 Ways)

You want a taller taskbar with two rows of icons, or you want to shrink one that is too tall, but dragging its edge does nothing even though Lock the taskbar is switched off. A policy value, TaskbarNoResize, fixes the taskbar at its current size. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/taskbar-cannot-be-resized/

## Files

- [`allow-resizing-taskbar.bat`](allow-resizing-taskbar.bat): the file that does the job. Double-click it.
- [`undo-allow-resizing-taskbar.bat`](undo-allow-resizing-taskbar.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/taskbar-cannot-be-resized/)).
3. Double-click `allow-resizing-taskbar.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-resizing-taskbar.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
