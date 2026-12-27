# Fix Windows Update Error 0x80246007 / 0x80200056: Update Will Not Download (Windows 10/11, 2 Ways)

Windows Update errors 0x80246007 and 0x80200056 mean an update could not be downloaded, usually because the BITS download service is disabled. Switch it back on by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80246007/

## Files

- [`fix-update-download.bat`](fix-update-download.bat): the file that does the job. Double-click it.
- [`undo-update-download.bat`](undo-update-download.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80246007/)).
3. Double-click `fix-update-download.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-update-download.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
