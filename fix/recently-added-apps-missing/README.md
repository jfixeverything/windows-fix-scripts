# Recently Added Apps Not Showing in the Start Menu: Setting Greyed Out (Windows 10/11, 2 Ways)

You install a program and look for it at the top of the Start menu, but the Recently added list never appears. In Settings, under Personalization, Start, the Show recently added apps switch is off and greyed out. A policy value, HideRecentlyAddedApps, removes that list from the Start menu. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/recently-added-apps-missing/

## Files

- [`show-recently-added-apps.bat`](show-recently-added-apps.bat): the file that does the job. Double-click it.
- [`undo-show-recently-added-apps.bat`](undo-show-recently-added-apps.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/recently-added-apps-missing/)).
3. Double-click `show-recently-added-apps.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-recently-added-apps.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
