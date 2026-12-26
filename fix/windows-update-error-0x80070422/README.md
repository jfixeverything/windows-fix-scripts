# Fix Windows Update Error 0x80070422

Error 0x80070422 means a service Windows Update depends on is disabled. Re-enable it by hand in Services, or with one script that restores all four update services.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/windows-update-error-0x80070422/

## Files

- [`fix-0x80070422.bat`](fix-0x80070422.bat): the file that does the job. Double-click it.
- [`undo-0x80070422.bat`](undo-0x80070422.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/windows-update-error-0x80070422/)).
3. Double-click `fix-0x80070422.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-0x80070422.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
