# Previous Versions Tab Missing: Cannot Restore an Older Version of a File or Folder (Windows 10/11, 2 Ways)

You overwrote a file and want the older copy back. Guides say: right-click the file or folder, Properties, Previous Versions. But on your PC that tab is not there, and Restore previous versions is missing from the right-click menu. A policy value, NoPreviousVersionsPage, removes it. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/previous-versions-tab-missing/

## Files

- [`show-previous-versions.bat`](show-previous-versions.bat): the file that does the job. Double-click it.
- [`undo-show-previous-versions.bat`](undo-show-previous-versions.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/previous-versions-tab-missing/)).
3. Double-click `show-previous-versions.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-previous-versions.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
