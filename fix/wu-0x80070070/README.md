# Fix Windows Update Error 0x80070070 / 0xC190020E: Not Enough Disk Space (Windows 10/11, 2 Ways)

Windows Update errors 0x80070070 and 0xC190020E mean there is not enough free space on the Windows drive to install the update. Clear the temporary files and the old update downloads, by hand or with one script, then try again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80070070/

## Files

- [`free-up-space.bat`](free-up-space.bat): the file that does the job. Double-click it.
- [`undo-free-up-space.bat`](undo-free-up-space.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80070070/)).
3. Double-click `free-up-space.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-free-up-space.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
