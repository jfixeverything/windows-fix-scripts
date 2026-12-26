# How to Make a Program Start Automatically With Windows

Make a program, file or folder open by itself at every sign-in by putting a shortcut in the Startup folder, by hand with shell:startup or with a small script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/add-a-program-to-windows-startup/

## Files

- [`start-with-windows.bat`](start-with-windows.bat): the file that does the job. Double-click it.
- [`undo-start-with-windows.bat`](undo-start-with-windows.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/add-a-program-to-windows-startup/)).
3. Double-click `start-with-windows.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-start-with-windows.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
