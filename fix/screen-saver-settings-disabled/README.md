# Screen Saver Settings Will Not Open: Disabled by the System Administrator (Windows 10/11, 2 Ways)

You click Screen saver settings to switch the screen saver on, off or change its waiting time, and the window does not open; Windows says the system administrator has disabled it. A policy value, NoDispScrSavPage, blocks the screen saver settings. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/screen-saver-settings-disabled/

## Files

- [`enable-screen-saver-settings.bat`](enable-screen-saver-settings.bat): the file that does the job. Double-click it.
- [`undo-enable-screen-saver-settings.bat`](undo-enable-screen-saver-settings.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/screen-saver-settings-disabled/)).
3. Double-click `enable-screen-saver-settings.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-screen-saver-settings.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
