# Stop File Explorer Showing Your Recent Files and Frequent Folders in Quick Access (Windows 10/11, 2 Ways)

File Explorer opens, and everyone who looks at the screen sees the files you opened last and the folders you use most. Quick access collects them by itself. Two values in your user profile switch the recent files and the frequent folders off; set them by hand or with one script. Folders you pinned yourself stay.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/quick-access-recent-files/

## Files

- [`hide-recent-files.bat`](hide-recent-files.bat): the file that does the job. Double-click it.
- [`undo-hide-recent-files.bat`](undo-hide-recent-files.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/quick-access-recent-files/)).
3. Double-click `hide-recent-files.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-hide-recent-files.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
