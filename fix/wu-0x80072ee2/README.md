# Fix Windows Update Error 0x80072ee2 / 0x8024402f: Connection Timed Out, Blocked by a Firewall Rule (Windows 10/11, 2 Ways)

Windows Update errors 0x80072ee2 and 0x8024402f mean the connection to the update servers timed out. If websites work but updates never do, a firewall rule may be blocking Windows Update. Find the blocking rules and switch them off, by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80072ee2/

## Files

- [`fix-update-firewall.bat`](fix-update-firewall.bat): the file that does the job. Double-click it.
- [`undo-update-firewall.bat`](undo-update-firewall.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80072ee2/)).
3. Double-click `fix-update-firewall.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-update-firewall.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
