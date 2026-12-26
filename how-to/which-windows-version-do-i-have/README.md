# Which Windows Do I Have? Check Version, Edition and Build

Find your Windows edition, version, build number and activation status, with winver and Settings or with a small read-only script that puts it all on one screen.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/which-windows-version-do-i-have/

## Files

- [`windows-version.bat`](windows-version.bat): the file that does the job. Double-click it.
- [`undo-windows-version.bat`](undo-windows-version.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/which-windows-version-do-i-have/)).
3. Double-click `windows-version.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-windows-version.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
