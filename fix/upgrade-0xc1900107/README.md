# Fix Windows Upgrade Error 0xC1900107: A Cleanup From a Previous Installation Attempt Is Still Pending (Windows 10/11, 2 Ways)

Error 0xC1900107 stops a Windows feature update or upgrade: a cleanup from a previous installation attempt is still pending. Leftover setup folders on drive C are in the way. Restart the PC first; if that does not help, delete those leftover folders by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/upgrade-0xc1900107/

## Files

- [`remove-setup-leftovers.bat`](remove-setup-leftovers.bat): the file that does the job. Double-click it.
- [`undo-remove-setup-leftovers.bat`](undo-remove-setup-leftovers.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/upgrade-0xc1900107/)).
3. Double-click `remove-setup-leftovers.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-remove-setup-leftovers.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
