# Fix: All Desktop Icons Disappeared in Windows 10 and 11

The desktop is empty because the Show desktop icons setting was switched off. Nothing is deleted. Switch it back on from the right-click menu, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/all-desktop-icons-disappeared/

## Files

- [`fix-desktop-icons.bat`](fix-desktop-icons.bat): the file that does the job. Double-click it.
- [`undo-desktop-icons.bat`](undo-desktop-icons.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/all-desktop-icons-disappeared/)).
3. Double-click `fix-desktop-icons.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-desktop-icons.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
