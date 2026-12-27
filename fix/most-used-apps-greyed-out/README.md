# "Show Most Used Apps" Greyed Out: Most Used List Missing From the Start Menu (Windows 10/11, 2 Ways)

The Most used list at the top of the Start menu is gone, and in Settings, under Personalization, Start, the switch Show most used apps is off and greyed out, so you cannot switch it back on. A policy value, NoStartMenuMFUprogramsList, removes the list and locks the switch. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/most-used-apps-greyed-out/

## Files

- [`restore-most-used-apps.bat`](restore-most-used-apps.bat): the file that does the job. Double-click it.
- [`undo-restore-most-used-apps.bat`](undo-restore-most-used-apps.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/most-used-apps-greyed-out/)).
3. Double-click `restore-most-used-apps.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restore-most-used-apps.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
