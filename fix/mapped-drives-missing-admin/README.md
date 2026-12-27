# Fix Mapped Network Drives Missing in Programs Run as Administrator / Elevated Command Prompt (Windows 10/11, 2 Ways)

Your mapped network drive works in File Explorer, but a program started with Run as administrator, or an administrator command prompt, cannot see it: "The system cannot find the drive specified". With User Account Control, Windows keeps two separate sign-ins for you, a normal one and an elevated one, and drives mapped in one are not visible in the other. One registry value, EnableLinkedConnections, links the two.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/mapped-drives-missing-admin/

## Files

- [`link-mapped-drives.bat`](link-mapped-drives.bat): the file that does the job. Double-click it.
- [`undo-link-mapped-drives.bat`](undo-link-mapped-drives.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/mapped-drives-missing-admin/)).
3. Double-click `link-mapped-drives.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-link-mapped-drives.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
