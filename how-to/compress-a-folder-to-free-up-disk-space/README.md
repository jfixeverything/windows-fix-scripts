# How to Compress a Folder to Free Up Disk Space in Windows

Make a folder take less disk space with the compression built into Windows. The files stay in place and open as before. By hand in the folder's Properties, or with a script that uses the compact command.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/compress-a-folder-to-free-up-disk-space/

## Files

- [`compress-folder.bat`](compress-folder.bat): the file that does the job. Double-click it.
- [`undo-compress-folder.bat`](undo-compress-folder.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/compress-a-folder-to-free-up-disk-space/)).
3. Double-click `compress-folder.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-compress-folder.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
