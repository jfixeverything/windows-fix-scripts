# Fix Error 0x80070652: Another Installation Is Already in Progress (Windows 10/11, 2 Ways)

Error 0x80070652, also shown as error 1618, says another installation is already in progress. Usually a Windows Installer process from an earlier setup is stuck in the background. End it by hand or with one script, then install again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/install-0x80070652/

## Files

- [`fix-stuck-installer.bat`](fix-stuck-installer.bat): the file that does the job. Double-click it.
- [`undo-stuck-installer.bat`](undo-stuck-installer.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/install-0x80070652/)).
3. Double-click `fix-stuck-installer.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stuck-installer.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
