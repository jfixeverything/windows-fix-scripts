# Fix System Restore Error 0x81000202: "Volume Shadow Copy Service Is Not Working" (Windows 10/11, 2 Ways)

The System Protection tab fails with 0x81000202 because the Volume Shadow Copy service is disabled. The same cause is behind 0x80042302 during a restore or backup. Set the service back by hand in Services, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/restore-0x81000202/

## Files

- [`fix-system-restore.bat`](fix-system-restore.bat): the file that does the job. Double-click it.
- [`undo-system-restore.bat`](undo-system-restore.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/restore-0x81000202/)).
3. Double-click `fix-system-restore.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-system-restore.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
