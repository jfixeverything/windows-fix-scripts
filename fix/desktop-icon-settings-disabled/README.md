# Desktop Icon Settings Will Not Open: Cannot Show This PC or Recycle Bin on the Desktop (Windows 10/11, 2 Ways)

You want This PC, the Recycle Bin or your user folder on the desktop, but in Settings, under Personalization, Themes, the Desktop icon settings link does not open the window with the checkboxes. On your own PC nobody should lock that: a policy value, NoDispBackgroundPage, blocks the desktop icon settings. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/desktop-icon-settings-disabled/

## Files

- [`unlock-desktop-icon-settings.bat`](unlock-desktop-icon-settings.bat): the file that does the job. Double-click it.
- [`undo-unlock-desktop-icon-settings.bat`](undo-unlock-desktop-icon-settings.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/desktop-icon-settings-disabled/)).
3. Double-click `unlock-desktop-icon-settings.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-unlock-desktop-icon-settings.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
