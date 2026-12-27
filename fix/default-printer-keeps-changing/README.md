# Fix Default Printer Keeps Changing by Itself (Windows 10/11, 2 Ways)

You set your default printer, and a few days later Windows prints to another one, or to "Microsoft Print to PDF". This is a feature: "Let Windows manage my default printer" makes the printer you used last the new default. Switch that feature off, by hand or with one script, and your choice stays.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/default-printer-keeps-changing/

## Files

- [`keep-my-default-printer.bat`](keep-my-default-printer.bat): the file that does the job. Double-click it.
- [`undo-keep-my-default-printer.bat`](undo-keep-my-default-printer.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/default-printer-keeps-changing/)).
3. Double-click `keep-my-default-printer.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-keep-my-default-printer.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
