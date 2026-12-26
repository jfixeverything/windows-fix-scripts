# Fix: Windows Cannot Find a Program That Exists on Your PC

A Debugger entry under Image File Execution Options points at a program that no longer exists, so Windows refuses to start the real one. Delete the entry in Registry Editor, or let one script find and remove every broken entry.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/windows-cannot-find-make-sure-you-typed-the-name/

## Files

- [`fix-ifeo.bat`](fix-ifeo.bat): the file that does the job. Double-click it.
- [`undo-ifeo.bat`](undo-ifeo.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/windows-cannot-find-make-sure-you-typed-the-name/)).
3. Double-click `fix-ifeo.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-ifeo.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
