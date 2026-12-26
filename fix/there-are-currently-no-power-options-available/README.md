# Fix: There Are Currently No Power Options Available

A policy value named NoClose hides Shut down, Restart and Sleep from the Start menu. Delete it in Registry Editor, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/there-are-currently-no-power-options-available/

## Files

- [`fix-poweroptions.bat`](fix-poweroptions.bat): the file that does the job. Double-click it.
- [`undo-poweroptions.bat`](undo-poweroptions.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/there-are-currently-no-power-options-available/)).
3. Double-click `fix-poweroptions.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-poweroptions.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
