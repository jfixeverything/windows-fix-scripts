# Fix "The Disk Is Write-Protected" Error 0x80070013 on a USB Stick, SD Card or External Drive (Windows 10/11, 2 Ways)

The disk is write-protected, error 0x80070013, stops you copying, deleting or formatting on a USB stick, SD card or external drive. If the drive has no lock switch, a read-only flag is set on the disk. Clear it by hand with diskpart or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/disk-0x80070013/

## Files

- [`remove-write-protection.bat`](remove-write-protection.bat): the file that does the job. Double-click it.
- [`undo-remove-write-protection.bat`](undo-remove-write-protection.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/disk-0x80070013/)).
3. Double-click `remove-write-protection.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-remove-write-protection.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
