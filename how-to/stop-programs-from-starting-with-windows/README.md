# How to Stop Programs From Starting With Windows 10 and 11

Switch off the programs that start by themselves when you sign in, with the Startup page in Settings or with a small script, without uninstalling anything.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/stop-programs-from-starting-with-windows/

## Files

- [`startup-programs.bat`](startup-programs.bat): the file that does the job. Double-click it.
- [`undo-startup-programs.bat`](undo-startup-programs.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/stop-programs-from-starting-with-windows/)).
3. Double-click `startup-programs.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-startup-programs.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
