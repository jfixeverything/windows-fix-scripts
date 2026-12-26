# How to List All Files in a Folder to a Text File or Excel

Get a list of every file in a folder, with sizes and dates, as a text file and as a CSV for Excel, with one dir command or with a small read-only script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/list-all-files-in-a-folder-to-text-file/

## Files

- [`list-files.bat`](list-files.bat): the file that does the job. Double-click it.
- [`undo-list-files.bat`](undo-list-files.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/list-all-files-in-a-folder-to-text-file/)).
3. Double-click `list-files.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-list-files.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
