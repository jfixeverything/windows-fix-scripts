# Fix "This Operation Has Been Cancelled Due to Restrictions in Effect on This Computer" When Opening a Program (Windows 10/11, 2 Ways)

You double-click a program, and instead of starting it Windows says: "This operation has been cancelled due to restrictions in effect on this computer. Please contact your system administrator." A policy holds a list of programs that may not be started, DisallowRun; malware and "lock-down" tools use it to block browsers, antivirus setups and system tools. Remove the list, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/operation-cancelled-restrictions/

## Files

- [`remove-program-block.bat`](remove-program-block.bat): the file that does the job. Double-click it.
- [`undo-remove-program-block.bat`](undo-remove-program-block.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/operation-cancelled-restrictions/)).
3. Double-click `remove-program-block.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-remove-program-block.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
