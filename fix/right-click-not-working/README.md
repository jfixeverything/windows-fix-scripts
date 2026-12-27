# Right-Click Not Working on Desktop and in File Explorer: No Context Menu (Windows 10/11, 2 Ways)

You right-click the desktop or a file in File Explorer, and no menu appears, while the right mouse button works fine in your browser and other programs. So the mouse is not broken: a policy value, NoViewContextMenu, switches the context menu of the desktop and File Explorer off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/right-click-not-working/

## Files

- [`enable-right-click.bat`](enable-right-click.bat): the file that does the job. Double-click it.
- [`undo-enable-right-click.bat`](undo-enable-right-click.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/right-click-not-working/)).
3. Double-click `enable-right-click.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-right-click.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
