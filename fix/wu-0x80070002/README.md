# Fix Windows Update Error 0x80070002 / 0x80070003 (Windows 10/11, 2 Ways)

Windows Update errors 0x80070002 and 0x80070003 mean downloaded update files are missing or damaged. Set the update cache folder aside so Windows builds a fresh one, by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80070002/

## Files

- [`fix-windows-update.bat`](fix-windows-update.bat): the file that does the job. Double-click it.
- [`undo-windows-update.bat`](undo-windows-update.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80070002/)).
3. Double-click `fix-windows-update.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-windows-update.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
