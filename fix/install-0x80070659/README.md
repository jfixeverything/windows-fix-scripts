# Fix Error 0x80070659 / Error 1625: This Installation Is Forbidden by System Policy (Windows 10/11, 2 Ways)

Error 0x80070659, also shown as Error 1625, says this installation is forbidden by system policy. A policy value switches the Windows Installer off, so no MSI package can be installed. On a home PC that is a leftover; remove it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/install-0x80070659/

## Files

- [`allow-installations.bat`](allow-installations.bat): the file that does the job. Double-click it.
- [`undo-allow-installations.bat`](undo-allow-installations.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/install-0x80070659/)).
3. Double-click `allow-installations.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-installations.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
