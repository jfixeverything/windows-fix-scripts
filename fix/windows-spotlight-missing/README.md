# Windows Spotlight Missing: No Daily Lock Screen Pictures, Option Gone From the List (Windows 10/11, 2 Ways)

You liked the daily changing pictures on the lock screen, and now they are gone. In Settings, under Personalization, Lock screen, the Background list only offers Picture and Slideshow; Windows spotlight is missing. A policy value, DisableWindowsSpotlightFeatures, switches Spotlight off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/windows-spotlight-missing/

## Files

- [`restore-windows-spotlight.bat`](restore-windows-spotlight.bat): the file that does the job. Double-click it.
- [`undo-restore-windows-spotlight.bat`](undo-restore-windows-spotlight.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/windows-spotlight-missing/)).
3. Double-click `restore-windows-spotlight.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restore-windows-spotlight.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
