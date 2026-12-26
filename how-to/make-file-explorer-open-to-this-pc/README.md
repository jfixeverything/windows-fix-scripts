# How to Make File Explorer Open to This PC

Make File Explorer start with This PC, your drives and main folders, in place of the Quick access list of recent files, through Folder Options or with a small script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/make-file-explorer-open-to-this-pc/

## Files

- [`explorer-start-page.bat`](explorer-start-page.bat): the file that does the job. Double-click it.
- [`undo-explorer-start-page.bat`](undo-explorer-start-page.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/make-file-explorer-open-to-this-pc/)).
3. Double-click `explorer-start-page.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-explorer-start-page.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
