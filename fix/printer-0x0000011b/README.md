# Fix Error 0x0000011b: Windows Cannot Connect to the Printer, Shared Network Printer (Windows 10/11, 2 Ways)

Error 0x0000011b, Windows cannot connect to the printer, appears when you add a printer that another PC shares. A security setting on the sharing PC refuses the connection. First update both PCs; if that does not help, relax that one setting on the sharing PC, by hand or with one script, knowing that it lowers protection.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/printer-0x0000011b/

## Files

- [`fix-shared-printer.bat`](fix-shared-printer.bat): the file that does the job. Double-click it.
- [`undo-shared-printer.bat`](undo-shared-printer.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/printer-0x0000011b/)).
3. Double-click `fix-shared-printer.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-shared-printer.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
