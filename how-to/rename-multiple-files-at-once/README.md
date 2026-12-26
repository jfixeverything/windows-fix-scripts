# How to Rename Multiple Files at Once in Windows 10 and 11

Give all the files in a folder a proper name with a number in one go, with F2 in File Explorer or with a small script that numbers them by date and shows a preview first.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/rename-multiple-files-at-once/

## Files

- [`rename-files.bat`](rename-files.bat): the file that does the job. Double-click it.
- [`undo-rename-files.bat`](undo-rename-files.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/rename-multiple-files-at-once/)).
3. Double-click `rename-files.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-rename-files.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
