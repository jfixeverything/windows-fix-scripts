# How to Force Close a Program That Is Not Responding

End a program that hangs and ignores the X, without restarting the PC: tasklist and taskkill by hand, or a script that finds the program by name, asks first and then closes it.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/force-close-a-program-that-is-not-responding/

## Files

- [`force-close.bat`](force-close.bat): the file that does the job. Double-click it.
- [`undo-force-close.bat`](undo-force-close.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/force-close-a-program-that-is-not-responding/)).
3. Double-click `force-close.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-force-close.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
