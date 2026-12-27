# Cannot Change or Turn Off Windows Sounds: Sounds Tab Missing, Sound Scheme Locked (Windows 10/11, 2 Ways)

You want to switch off the Windows error and notification sounds, or pick other ones, but in the Sound window the Sounds tab is missing, and in Settings, under Themes, Sounds does nothing. On your own PC nobody should lock that: a policy value, NoChangingSoundScheme, stops the sound scheme from being changed. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/sound-scheme-cannot-be-changed/

## Files

- [`unlock-sound-scheme.bat`](unlock-sound-scheme.bat): the file that does the job. Double-click it.
- [`undo-unlock-sound-scheme.bat`](undo-unlock-sound-scheme.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/sound-scheme-cannot-be-changed/)).
3. Double-click `unlock-sound-scheme.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-unlock-sound-scheme.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
