# Pause Updates Greyed Out or Missing in Windows Update Settings (Windows 10/11, 2 Ways)

You want to hold Windows updates back for a week before a trip or a deadline, but in Settings, under Update and Security, Windows Update, Pause updates for 7 days is greyed out or missing, and a red line says that some settings are managed by your organization. On your own PC there is no organization: a policy value, SetDisablePauseUXAccess, takes the pause feature away. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/pause-updates-greyed-out/

## Files

- [`enable-pause-updates.bat`](enable-pause-updates.bat): the file that does the job. Double-click it.
- [`undo-enable-pause-updates.bat`](undo-enable-pause-updates.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/pause-updates-greyed-out/)).
3. Double-click `enable-pause-updates.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-pause-updates.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
