# How to Check Hard Disk or SSD Health in Windows 10 and 11

Ask Windows whether your hard disk or SSD still counts as healthy: one wmic command by hand, or a read-only script that lists every disk with type, size, health and free space.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/check-hard-disk-or-ssd-health/

## Files

- [`disk-health.bat`](disk-health.bat): the file that does the job. Double-click it.
- [`undo-disk-health.bat`](undo-disk-health.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/check-hard-disk-or-ssd-health/)).
3. Double-click `disk-health.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-disk-health.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
