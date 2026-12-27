# Fix "The File or Directory Is Corrupted and Unreadable" Error 0x80070570 on a USB Stick or External Drive (Windows 10/11, 2 Ways)

The file or directory is corrupted and unreadable, error 0x80070570, means the file system on that drive has errors, usually after the drive was unplugged while in use. The Windows disk check can repair the file system. Run it by hand or with one script that asks for the drive letter.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/disk-0x80070570/

## Files

- [`repair-drive.bat`](repair-drive.bat): the file that does the job. Double-click it.
- [`undo-repair-drive.bat`](undo-repair-drive.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/disk-0x80070570/)).
3. Double-click `repair-drive.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-repair-drive.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
