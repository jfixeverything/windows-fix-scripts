# Fix Error 0x80072f8f in Windows Update, Store and Activation: Wrong Date and Time (Windows 10/11, 2 Ways)

Error 0x80072f8f in Windows Update, the Microsoft Store or activation usually means the PC clock is wrong, so secure connections are refused. Turn automatic time back on and sync, by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/clock-0x80072f8f/

## Files

- [`fix-wrong-clock.bat`](fix-wrong-clock.bat): the file that does the job. Double-click it.
- [`undo-wrong-clock.bat`](undo-wrong-clock.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/clock-0x80072f8f/)).
3. Double-click `fix-wrong-clock.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-wrong-clock.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
