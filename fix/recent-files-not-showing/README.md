# Recent Files Not Showing: Jump Lists and Quick Access Stay Empty (Windows 10/11, 2 Ways)

You want to reopen the document you worked on yesterday, but the list of recent files in Quick access is empty, and right-clicking a program on the taskbar shows no recent items either. Windows is not remembering what you open. A policy value, NoRecentDocsHistory, switches that history off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/recent-files-not-showing/

## Files

- [`restore-recent-files.bat`](restore-recent-files.bat): the file that does the job. Double-click it.
- [`undo-restore-recent-files.bat`](undo-restore-recent-files.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/recent-files-not-showing/)).
3. Double-click `restore-recent-files.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restore-recent-files.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
