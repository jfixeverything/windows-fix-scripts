# How to Delete Temp Files and Free Up Disk Space in Windows

Get disk space back by deleting temporary files and emptying the Recycle Bin, by hand through the Temp folder or with a small script that shows the sizes and asks before it deletes anything.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/delete-temporary-files-to-free-up-disk-space/

## Files

- [`clean-temp-files.bat`](clean-temp-files.bat): the file that does the job. Double-click it.
- [`undo-clean-temp-files.bat`](undo-clean-temp-files.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/delete-temporary-files-to-free-up-disk-space/)).
3. Double-click `clean-temp-files.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-clean-temp-files.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
