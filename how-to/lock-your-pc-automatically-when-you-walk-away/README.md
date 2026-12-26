# How to Make Windows Lock Automatically When You Walk Away

Make Windows lock itself after a few minutes without mouse or keyboard and ask for your password when you return, through Screen Saver Settings or with a small script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/lock-your-pc-automatically-when-you-walk-away/

## Files

- [`auto-lock.bat`](auto-lock.bat): the file that does the job. Double-click it.
- [`undo-auto-lock.bat`](undo-auto-lock.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/lock-your-pc-automatically-when-you-walk-away/)).
3. Double-click `auto-lock.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-auto-lock.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
