# Fix Windows Update Error 0x80070005: Access Is Denied (Windows 10/11, 2 Ways)

Windows Update error 0x80070005 means access is denied: Windows is not allowed to write into its own update folder, because the permissions on that folder were changed. Put the standard permissions back by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80070005/

## Files

- [`fix-update-permissions.bat`](fix-update-permissions.bat): the file that does the job. Double-click it.
- [`undo-update-permissions.bat`](undo-update-permissions.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80070005/)).
3. Double-click `fix-update-permissions.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-update-permissions.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
