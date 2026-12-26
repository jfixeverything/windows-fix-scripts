# How to Check Your PC Specs in Windows 10 and 11

Find the processor, memory, graphics card, disk and Windows version of any PC with the built-in System Information tool, or get them all in one text file with a small script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/check-your-pc-specs/

## Files

- [`pc-specs.bat`](pc-specs.bat): the file that does the job. Double-click it.
- [`undo-pc-specs.bat`](undo-pc-specs.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/check-your-pc-specs/)).
3. Double-click `pc-specs.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-pc-specs.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
