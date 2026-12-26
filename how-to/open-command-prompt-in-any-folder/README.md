# How to Open Command Prompt in Any Folder in Windows

Open Command Prompt directly in the folder you are looking at, with the address bar trick or by putting Open command window here back in the right-click menu.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/open-command-prompt-in-any-folder/

## Files

- [`cmd-here.bat`](cmd-here.bat): the file that does the job. Double-click it.
- [`undo-cmd-here.bat`](undo-cmd-here.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/open-command-prompt-in-any-folder/)).
3. Double-click `cmd-here.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-cmd-here.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
