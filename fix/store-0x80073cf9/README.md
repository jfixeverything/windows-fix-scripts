# Fix Microsoft Store Error 0x80073CF9: App Install or Update Failed (Windows 10/11, 2 Ways)

Microsoft Store error 0x80073CF9 stops apps from installing or updating. A long-known cause: a working folder that the Store installer expects inside the Windows folder, AUInstallAgent, is missing. Create the folder by hand or with one script, then try the install again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-0x80073cf9/

## Files

- [`fix-store-folders.bat`](fix-store-folders.bat): the file that does the job. Double-click it.
- [`undo-store-folders.bat`](undo-store-folders.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-0x80073cf9/)).
3. Double-click `fix-store-folders.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-store-folders.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
