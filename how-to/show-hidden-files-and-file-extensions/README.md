# How to Show Hidden Files and File Extensions in Windows

Make Windows show the full name of every file (.jpg, .txt, .exe) and the files it hides, with two ticks in File Explorer or with a small script that needs no administrator rights.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/show-hidden-files-and-file-extensions/

## Files

- [`show-hidden-files.bat`](show-hidden-files.bat): the file that does the job. Double-click it.
- [`undo-show-hidden-files.bat`](undo-show-hidden-files.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/show-hidden-files-and-file-extensions/)).
3. Double-click `show-hidden-files.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-hidden-files.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
