# Fix Windows Update Error 0x80072ee7: Server Name Could Not Be Resolved (Windows 10/11, 2 Ways)

Windows Update error 0x80072ee7 means the update server's name could not be resolved, often because lines in the hosts file block Microsoft's servers. Remove them by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80072ee7/

## Files

- [`fix-hosts-file.bat`](fix-hosts-file.bat): the file that does the job. Double-click it.
- [`undo-hosts-file.bat`](undo-hosts-file.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80072ee7/)).
3. Double-click `fix-hosts-file.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-hosts-file.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
