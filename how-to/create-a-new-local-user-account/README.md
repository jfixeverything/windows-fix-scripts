# How to Create a New Local User Account in Windows 10 and 11

Add a second user to a Windows PC without a Microsoft account or email address, and optionally make it an administrator, with two commands or with a small script that asks for the name and password.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/create-a-new-local-user-account/

## Files

- [`new-user-account.bat`](new-user-account.bat): the file that does the job. Double-click it.
- [`undo-new-user-account.bat`](undo-new-user-account.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/create-a-new-local-user-account/)).
3. Double-click `new-user-account.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-new-user-account.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
