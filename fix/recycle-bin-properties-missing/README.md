# Recycle Bin Properties Missing or Greyed Out: Cannot Change Recycle Bin Size or Settings (Windows 10/11, 2 Ways)

You want to give the Recycle Bin more space, or get the delete confirmation back, but when you right-click the Recycle Bin, Properties is missing or greyed out. On your own PC nobody should lock that: a policy value, NoPropertiesRecycleBin, hides the Recycle Bin properties. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/recycle-bin-properties-missing/

## Files

- [`show-recycle-bin-properties.bat`](show-recycle-bin-properties.bat): the file that does the job. Double-click it.
- [`undo-show-recycle-bin-properties.bat`](undo-show-recycle-bin-properties.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/recycle-bin-properties-missing/)).
3. Double-click `show-recycle-bin-properties.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-recycle-bin-properties.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
