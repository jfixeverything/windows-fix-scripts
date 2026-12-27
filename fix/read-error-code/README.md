# How to Read Any Windows Error Code (0x80070005, 0xC0000135 and More) - Windows 10/11

Windows can tell you what an error code like 0x80070005 means. Use the built-in certutil -error command, learn what the digits stand for, or use a small lookup file.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/read-error-code/

## Files

- [`error-code-lookup.bat`](error-code-lookup.bat): the file that does the job. Double-click it.
- [`undo-error-code-lookup.bat`](undo-error-code-lookup.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/read-error-code/)).
3. Double-click `error-code-lookup.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-error-code-lookup.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
