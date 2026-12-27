# Fix Windows Update Error 0x8024002e / 0x8024500c: Access to Windows Update Is Blocked by Policy (Windows 10/11, 2 Ways)

Windows Update errors 0x8024002e and 0x8024500c mean a policy on the PC forbids it to use Microsoft's update servers. On a home PC that policy is a leftover from a stop-updates tool. Remove it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x8024002e/

## Files

- [`allow-windows-update.bat`](allow-windows-update.bat): the file that does the job. Double-click it.
- [`undo-allow-windows-update.bat`](undo-allow-windows-update.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x8024002e/)).
3. Double-click `allow-windows-update.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-windows-update.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
