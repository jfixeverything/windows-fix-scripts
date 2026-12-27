# Fix Windows Stuck in Safe Mode: PC Starts in Safe Mode Every Time (Windows 10/11, 2 Ways)

Windows starts in Safe Mode on every boot, with black corners and no way back, usually after you ticked "Safe boot" in msconfig or followed a guide that used bcdedit. The safe-boot switch is stored in the boot configuration and stays until someone removes it. Remove it with one command, or with one script, and restart.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/stuck-in-safe-mode/

## Files

- [`leave-safe-mode.bat`](leave-safe-mode.bat): the file that does the job. Double-click it.
- [`undo-leave-safe-mode.bat`](undo-leave-safe-mode.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/stuck-in-safe-mode/)).
3. Double-click `leave-safe-mode.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-leave-safe-mode.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
