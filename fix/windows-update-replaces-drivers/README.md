# Stop Windows Update Replacing Your Drivers (Graphics, Sound, Printer) (Windows 10/11, 2 Ways)

You install the driver you want, for the graphics card, the sound or a printer, and a few days later Windows Update puts its own version over it, and the problem you had fixed is back. One policy value tells Windows Update to leave drivers alone; set it by hand or with one script. Security and quality updates keep coming as before.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/windows-update-replaces-drivers/

## Files

- [`stop-driver-updates.bat`](stop-driver-updates.bat): the file that does the job. Double-click it.
- [`undo-stop-driver-updates.bat`](undo-stop-driver-updates.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/windows-update-replaces-drivers/)).
3. Double-click `stop-driver-updates.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-driver-updates.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
