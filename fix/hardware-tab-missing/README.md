# Hardware Tab Missing in Mouse, Keyboard and Drive Properties (Windows 10/11, 2 Ways)

A guide tells you to open Mouse Properties, Keyboard Properties or the properties of a drive, and click the Hardware tab to reach the device and its driver. But on your PC that tab is not there. A policy value, NoHardwareTab, removes the Hardware tab from those windows. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/hardware-tab-missing/

## Files

- [`show-hardware-tab.bat`](show-hardware-tab.bat): the file that does the job. Double-click it.
- [`undo-show-hardware-tab.bat`](undo-show-hardware-tab.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/hardware-tab-missing/)).
3. Double-click `show-hardware-tab.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-hardware-tab.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
