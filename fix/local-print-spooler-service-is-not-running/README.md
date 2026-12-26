# Fix: The Local Print Spooler Service Is Not Running

The Print Spooler service is stopped or disabled, so no printer can be added or used. Start it by hand in Services, or with one script that also clears stuck print jobs.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/local-print-spooler-service-is-not-running/

## Files

- [`fix-spooler.bat`](fix-spooler.bat): the file that does the job. Double-click it.
- [`undo-spooler.bat`](undo-spooler.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/local-print-spooler-service-is-not-running/)).
3. Double-click `fix-spooler.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-spooler.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

Video: https://youtu.be/tARj5FaCpvg

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
