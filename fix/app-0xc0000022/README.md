# Fix Error 0xc0000022: The Application Was Unable to Start Correctly, Access Is Denied (Windows 10/11, 2 Ways)

Error 0xc0000022, the application was unable to start correctly, means access is denied: Windows is not allowed to read or run the program's file, because its permissions were changed. Put the standard permissions back on that file by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/app-0xc0000022/

## Files

- [`fix-program-permissions.bat`](fix-program-permissions.bat): the file that does the job. Double-click it.
- [`undo-program-permissions.bat`](undo-program-permissions.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/app-0xc0000022/)).
3. Double-click `fix-program-permissions.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-program-permissions.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
