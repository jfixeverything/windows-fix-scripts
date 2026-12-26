# How to Add a Folder to the PATH in Windows 10 and 11

Make Windows find your tools by name from any Command Prompt: add their folder to your user PATH through Environment Variables, or with a small script that keeps the existing entries intact.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/add-a-folder-to-the-path-environment-variable/

## Files

- [`add-to-path.bat`](add-to-path.bat): the file that does the job. Double-click it.
- [`undo-add-to-path.bat`](undo-add-to-path.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/add-a-folder-to-the-path-environment-variable/)).
3. Double-click `add-to-path.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-add-to-path.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
