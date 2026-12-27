# Fix Windows Update Error 0x80070BC9: A Pending Restart Blocks Every Update (Windows 10/11, 2 Ways)

Windows Update error 0x80070BC9 means: a restart is pending, and no other update can install until it happens. Usually a restart is all it takes. If the error stays after restarting, Windows is stuck on a stale "restart required" flag in the registry. Remove that flag by hand or with one script, then check for updates again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80070bc9/

## Files

- [`clear-restart-flag.bat`](clear-restart-flag.bat): the file that does the job. Double-click it.
- [`undo-clear-restart-flag.bat`](undo-clear-restart-flag.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80070bc9/)).
3. Double-click `clear-restart-flag.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-clear-restart-flag.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
