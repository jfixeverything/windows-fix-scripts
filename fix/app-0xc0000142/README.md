# Fix Error 0xc0000142: The Application Was Unable to Start Correctly (Windows 10/11, 2 Ways)

Error 0xc0000142, the application was unable to start correctly, often hits many programs at once. A common cause is a leftover entry that tells Windows to load an extra DLL file into every program; when that file is gone or broken, programs fail to start. Clear that entry by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/app-0xc0000142/

## Files

- [`clear-appinit-dlls.bat`](clear-appinit-dlls.bat): the file that does the job. Double-click it.
- [`undo-clear-appinit-dlls.bat`](undo-clear-appinit-dlls.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/app-0xc0000142/)).
3. Double-click `clear-appinit-dlls.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-clear-appinit-dlls.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
