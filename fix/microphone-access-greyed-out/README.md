# Microphone Not Working in Apps: "Allow Apps to Access Your Microphone" Greyed Out (Windows 10/11, 2 Ways)

Nobody hears you in calls, and the voice recorder records nothing, although the microphone is plugged in and not muted. In Settings, under Privacy, Microphone, the switch Allow apps to access your microphone is off and greyed out, with a note that some settings are managed by your organization. A policy value, LetAppsAccessMicrophone = 2, denies the microphone to all apps. Remove it, by hand or with one script, then restart.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/microphone-access-greyed-out/

## Files

- [`allow-microphone-access.bat`](allow-microphone-access.bat): the file that does the job. Double-click it.
- [`undo-allow-microphone-access.bat`](undo-allow-microphone-access.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/microphone-access-greyed-out/)).
3. Double-click `allow-microphone-access.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-microphone-access.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
