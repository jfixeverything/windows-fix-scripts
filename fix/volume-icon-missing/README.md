# Volume Icon Missing From the Taskbar and Greyed Out in Settings (Windows 10/11, 2 Ways)

The speaker icon next to the clock is gone, so you cannot reach the volume slider. In Settings, under Turn system icons on or off, the Volume switch is off and greyed out. The sound itself still works. A policy value, HideSCAVolume, hides the icon and locks that switch. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/volume-icon-missing/

## Files

- [`show-volume-icon.bat`](show-volume-icon.bat): the file that does the job. Double-click it.
- [`undo-show-volume-icon.bat`](undo-show-volume-icon.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/volume-icon-missing/)).
3. Double-click `show-volume-icon.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-volume-icon.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
