# Fix No Dump Files After a Blue Screen: Minidump Folder Is Empty, MEMORY.DMP Missing (Windows 10/11, 2 Ways)

Your PC had a blue screen, but the Minidump folder is empty and there is no MEMORY.DMP, so no tool can tell you what crashed. Writing crash dumps is switched off, often by a tuning tool that wanted to save disk space. Switch it back to the Windows default, automatic memory dump, by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/no-dump-files/

## Files

- [`enable-crash-dumps.bat`](enable-crash-dumps.bat): the file that does the job. Double-click it.
- [`undo-enable-crash-dumps.bat`](undo-enable-crash-dumps.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/no-dump-files/)).
3. Double-click `enable-crash-dumps.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-crash-dumps.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
