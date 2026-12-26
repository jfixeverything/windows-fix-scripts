# How to Take Ownership of a Folder You Cannot Open in Windows

Get into a folder that says you don't have permission, such as one left by an old Windows or a deleted account: takeown and icacls by hand, or a script that does both for one folder and refuses system folders.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/take-ownership-of-a-folder-you-cannot-open/

## Files

- [`take-ownership.bat`](take-ownership.bat): the file that does the job. Double-click it.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/take-ownership-of-a-folder-you-cannot-open/)).
3. Double-click `take-ownership.bat`. If Windows asks for administrator rights, choose Yes.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
