# Xbox Game Bar Will Not Record: Windows + G and Captures Switched Off, Settings Greyed Out (Windows 10/11, 2 Ways)

You press Windows + G to record a game clip or take a screenshot, and the Game Bar does not record. In Settings, under Gaming, the Xbox Game Bar and Captures switches are off and greyed out, with a red line saying that some settings are managed by your organization. On your own PC there is no organization: a policy value, AllowGameDVR = 0, switches game recording off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/game-bar-recording-disabled/

## Files

- [`enable-game-recording.bat`](enable-game-recording.bat): the file that does the job. Double-click it.
- [`undo-enable-game-recording.bat`](undo-enable-game-recording.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/game-bar-recording-disabled/)).
3. Double-click `enable-game-recording.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-game-recording.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
