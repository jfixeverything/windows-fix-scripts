# OneDrive Will Not Start or Open: Missing From File Explorer After a Tweak Tool (Windows 10/11, 2 Ways)

You click OneDrive in the Start menu and nothing happens: no cloud icon next to the clock, no sign-in window, and OneDrive is gone from the left side of File Explorer. Reinstalling does not help. A policy value, DisableFileSyncNGSC, stops OneDrive from running; many debloat and privacy tools set it. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/onedrive-disabled-by-policy/

## Files

- [`allow-onedrive.bat`](allow-onedrive.bat): the file that does the job. Double-click it.
- [`undo-allow-onedrive.bat`](undo-allow-onedrive.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/onedrive-disabled-by-policy/)).
3. Double-click `allow-onedrive.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-onedrive.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
