# Fix "This App Can't Open While Using the Built-in Administrator Account" (Windows 10/11, 2 Ways)

Signed in as the built-in Administrator, Windows refuses to open Edge, Photos, the Store, Calculator and other apps: "This app can't be opened using the Built-in Administrator account". Modern apps only run when User Account Control protects the account. One policy value switches that protection on for the built-in Administrator; set it by hand or with one script, and restart.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/app-builtin-administrator/

## Files

- [`allow-apps-for-administrator.bat`](allow-apps-for-administrator.bat): the file that does the job. Double-click it.
- [`undo-allow-apps-for-administrator.bat`](undo-allow-apps-for-administrator.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/app-builtin-administrator/)).
3. Double-click `allow-apps-for-administrator.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-apps-for-administrator.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
