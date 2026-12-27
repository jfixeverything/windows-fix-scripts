# Fix Error 0x80071AC3: The Operation Could Not Be Completed Because the Volume Is Dirty (Windows 10/11, 2 Ways)

Error 0x80071AC3, the volume is dirty, stops you copying files to a USB stick, SD card or external drive. Windows has marked the drive as needing a check. Run the check by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/disk-0x80071ac3/

## Files

- [`fix-dirty-drive.bat`](fix-dirty-drive.bat): the file that does the job. Double-click it.
- [`undo-dirty-drive.bat`](undo-dirty-drive.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/disk-0x80071ac3/)).
3. Double-click `fix-dirty-drive.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-dirty-drive.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
