# Right-Click Not Working in the Start Menu: Cannot Pin, Unpin or Uninstall Apps (Windows 10, 2 Ways)

You right-click an app or a tile in the Start menu to pin it, unpin it or uninstall it, and no menu appears, while right-click works fine on the desktop. So the mouse is not broken: a policy value, NoChangeStartMenu, blocks changes to the Start menu and with them its right-click menus. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/start-menu-right-click-disabled/

## Files

- [`enable-start-right-click.bat`](enable-start-right-click.bat): the file that does the job. Double-click it.
- [`undo-enable-start-right-click.bat`](undo-enable-start-right-click.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/start-menu-right-click-disabled/)).
3. Double-click `enable-start-right-click.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-start-right-click.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
