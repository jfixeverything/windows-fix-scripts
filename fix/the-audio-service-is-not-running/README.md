# Fix The Audio Service Is Not Running (No Sound, Red X)

The Windows Audio service is stopped or disabled, so there is no sound and the speaker icon shows a red X. Start it by hand in Services, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/the-audio-service-is-not-running/

## Files

- [`fix-audio.bat`](fix-audio.bat): the file that does the job. Double-click it.
- [`undo-audio.bat`](undo-audio.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/the-audio-service-is-not-running/)).
3. Double-click `fix-audio.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-audio.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
