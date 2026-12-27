# Cannot Change the Accent Color: Colors Settings Greyed Out (Windows 10/11, 2 Ways)

You want another accent color for the Start menu, taskbar and window borders, but in Settings, under Personalization, Colors, the choices are greyed out, with a red line saying that some settings are managed by your organization. On your own PC there is no organization: a policy value, NoDispAppearancePage, locks the color settings. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/accent-color-cannot-be-changed/

## Files

- [`unlock-colors.bat`](unlock-colors.bat): the file that does the job. Double-click it.
- [`undo-unlock-colors.bat`](undo-unlock-colors.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/accent-color-cannot-be-changed/)).
3. Double-click `unlock-colors.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-unlock-colors.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
