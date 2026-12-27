# "Filename Too Long" / "Path Too Long" Error: Enable Long Paths, Remove the 260 Character Limit (Windows 10/11, 2 Ways)

Git stops with "Filename too long", Python or npm fail while installing packages, an archive will not unpack: the full path of a file is longer than 260 characters, an old Windows limit. Since Windows 10 that limit can be lifted with one registry value, for programs built to use long paths. Set it by hand or with one script. File Explorer itself keeps the old limit.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/enable-long-paths/

## Files

- [`enable-long-paths.bat`](enable-long-paths.bat): the file that does the job. Double-click it.
- [`undo-enable-long-paths.bat`](undo-enable-long-paths.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/enable-long-paths/)).
3. Double-click `enable-long-paths.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-long-paths.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
