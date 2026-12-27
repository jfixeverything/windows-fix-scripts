# Fix Windows Update Error 0x80070103: Driver Update Keeps Failing (Windows 10/11, 2 Ways)

Windows Update error 0x80070103 appears when Windows keeps offering a driver that is already installed, or one that is older than the driver you have. The update fails again and again. Nothing is broken; you can tell Windows Update to stop offering drivers, by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80070103/

## Files

- [`stop-driver-updates.bat`](stop-driver-updates.bat): the file that does the job. Double-click it.
- [`undo-stop-driver-updates.bat`](undo-stop-driver-updates.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80070103/)).
3. Double-click `stop-driver-updates.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-driver-updates.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
