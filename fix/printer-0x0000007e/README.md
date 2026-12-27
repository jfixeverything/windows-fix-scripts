# Fix Error 0x0000007e: Windows Cannot Connect to the Printer, The Specified Module Could Not Be Found (Windows 10/11, 2 Ways)

Error 0x0000007e, Windows cannot connect to the printer, the specified module could not be found, appears with shared network printers. The printer's entry in the registry asks for a helper file that this PC does not have. Remove that one leftover entry by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/printer-0x0000007e/

## Files

- [`fix-printer-module.bat`](fix-printer-module.bat): the file that does the job. Double-click it.
- [`undo-printer-module.bat`](undo-printer-module.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/printer-0x0000007e/)).
3. Double-click `fix-printer-module.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-printer-module.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
