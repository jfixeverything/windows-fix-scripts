# No Internet? Find Out If It's Your PC, Router or Provider

Find out where an internet connection stops: in the PC, at the router, at the provider or at DNS, with four commands or with a small script that runs five tests and tells you the result in plain words.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/check-if-no-internet-is-pc-router-or-provider/

## Files

- [`internet-check.bat`](internet-check.bat): the file that does the job. Double-click it.
- [`undo-internet-check.bat`](undo-internet-check.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/check-if-no-internet-is-pc-router-or-provider/)).
3. Double-click `internet-check.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-internet-check.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
