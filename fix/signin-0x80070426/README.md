# Fix Error 0x80070426: Microsoft Account Sign-In and Store Not Working, The Service Has Not Been Started (Windows 10/11, 2 Ways)

Error 0x80070426, the service has not been started, appears when you sign in with a Microsoft account, open the Microsoft Store or sync Mail. The Microsoft Account Sign-in Assistant service is disabled. Switch it back on by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/signin-0x80070426/

## Files

- [`fix-signin-service.bat`](fix-signin-service.bat): the file that does the job. Double-click it.
- [`undo-signin-service.bat`](undo-signin-service.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/signin-0x80070426/)).
3. Double-click `fix-signin-service.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-signin-service.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
