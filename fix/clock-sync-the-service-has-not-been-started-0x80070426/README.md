# Fix Clock Sync 0x80070426: The Service Has Not Been Started

The Windows Time service is disabled, so the clock cannot synchronize and drifts. Start it by hand in Services, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/clock-sync-the-service-has-not-been-started-0x80070426/

## Files

- [`fix-time-sync.bat`](fix-time-sync.bat): the file that does the job. Double-click it.
- [`undo-time-sync.bat`](undo-time-sync.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/clock-sync-the-service-has-not-been-started-0x80070426/)).
3. Double-click `fix-time-sync.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-time-sync.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
