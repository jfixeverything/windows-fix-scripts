# How to Find What Is Taking Up Space on Your C: Drive

Find out which folders and files take the most space on the C: drive, with the Storage page built into Windows or with a small read-only script that lists your biggest folders and files.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/find-what-is-taking-up-space-on-c-drive/

## Files

- [`disk-report.bat`](disk-report.bat): the file that does the job. Double-click it.
- [`undo-disk-report.bat`](undo-disk-report.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/find-what-is-taking-up-space-on-c-drive/)).
3. Double-click `disk-report.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-disk-report.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
