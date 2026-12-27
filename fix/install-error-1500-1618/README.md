# Fix Error 1500 / 1618: Another Installation Is in Progress, You Must Complete That Installation First (Windows 10/11, 2 Ways)

A setup stops with "Error 1500. Another installation is in progress. You must complete that installation before continuing this one", or with error 1618, although nothing else is installing. Windows Installer notes a running installation in the registry, and after a crash or a cancelled setup that note stays behind. Remove the stale note by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/install-error-1500-1618/

## Files

- [`clear-stuck-installation.bat`](clear-stuck-installation.bat): the file that does the job. Double-click it.
- [`undo-clear-stuck-installation.bat`](undo-clear-stuck-installation.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/install-error-1500-1618/)).
3. Double-click `clear-stuck-installation.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-clear-stuck-installation.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
