# Fix "Your System Administrator Has Disabled Launching of the Display Control Panel" (Windows 10/11, 2 Ways)

You want to change the resolution, the scaling or the wallpaper, and Windows says: "Your system administrator has disabled launching of the Display Control Panel." On your own PC there is no administrator but you: a policy value, NoDispCPL, blocks the display settings. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/display-settings-disabled/

## Files

- [`enable-display-settings.bat`](enable-display-settings.bat): the file that does the job. Double-click it.
- [`undo-enable-display-settings.bat`](undo-enable-display-settings.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/display-settings-disabled/)).
3. Double-click `enable-display-settings.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-display-settings.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
