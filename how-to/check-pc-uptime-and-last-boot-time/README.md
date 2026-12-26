# How to Check PC Uptime and Last Boot Time in Windows

See when Windows was last started and how long it has been running, with one systeminfo command or with a small read-only script that also lists the last starts and shutdowns.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/check-pc-uptime-and-last-boot-time/

## Files

- [`uptime.bat`](uptime.bat): the file that does the job. Double-click it.
- [`undo-uptime.bat`](undo-uptime.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/check-pc-uptime-and-last-boot-time/)).
3. Double-click `uptime.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-uptime.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
