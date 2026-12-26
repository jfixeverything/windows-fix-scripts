# How to Set a Password to Never Expire in Windows 10 and 11

Stop Windows from asking for a new password every few weeks: tick "Password never expires" for a local account in Local Users and Groups, or with a script that shows the expiry date before and after.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/set-password-to-never-expire/

## Files

- [`password-never-expires.bat`](password-never-expires.bat): the file that does the job. Double-click it.
- [`undo-password-never-expires.bat`](undo-password-never-expires.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/set-password-to-never-expire/)).
3. Double-click `password-never-expires.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-password-never-expires.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
