# How to Find Out Why Your PC Crashed in Windows 10 and 11

See what crashed on your PC and when: program crashes, hangs, blue screens and unexpected shutdowns. Use Reliability Monitor by hand, or a read-only script that lists the last 30 days.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/find-out-why-your-pc-crashed/

## Files

- [`crash-report.bat`](crash-report.bat): the file that does the job. Double-click it.
- [`undo-crash-report.bat`](undo-crash-report.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/find-out-why-your-pc-crashed/)).
3. Double-click `crash-report.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-crash-report.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
