# Fix One Website Not Opening on One PC: Check the Hosts File

A line in the Windows hosts file points the site at an address where nothing answers, so that one site fails in every browser while everything else works. Remove the line by hand, or reset the hosts file with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/one-website-will-not-open-hosts-file/

## Files

- [`fix-hosts.bat`](fix-hosts.bat): the file that does the job. Double-click it.
- [`undo-hosts.bat`](undo-hosts.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/one-website-will-not-open-hosts-file/)).
3. Double-click `fix-hosts.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-hosts.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
