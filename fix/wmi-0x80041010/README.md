# Fix WMI Error 0x80041010 "Invalid Class" and a Corrupt WMI Repository (Windows 10/11, 2 Ways)

Error 0x80041010, invalid class, comes from WMI, the part of Windows that programs ask for system information. When its database, the repository, is damaged or a class is missing, installers, system tools and scripts fail. Check and repair the repository by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wmi-0x80041010/

## Files

- [`repair-wmi.bat`](repair-wmi.bat): the file that does the job. Double-click it.
- [`undo-repair-wmi.bat`](undo-repair-wmi.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wmi-0x80041010/)).
3. Double-click `repair-wmi.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-repair-wmi.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
