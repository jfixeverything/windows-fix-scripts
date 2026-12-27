# Fix Error 0x00000709: Cannot Set Default Printer (Windows 10/11, 2 Ways)

Error 0x00000709 appears when you try to set a default printer and Windows refuses. Usually Windows is managing the default printer itself. Switch that off and restart the print spooler, by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/printer-0x00000709/

## Files

- [`fix-default-printer.bat`](fix-default-printer.bat): the file that does the job. Double-click it.
- [`undo-default-printer.bat`](undo-default-printer.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/printer-0x00000709/)).
3. Double-click `fix-default-printer.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-default-printer.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
