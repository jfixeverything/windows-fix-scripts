# Folder Options Missing or Greyed Out in File Explorer: Cannot Show Hidden Files (Windows 10/11, 2 Ways)

You want to show hidden files or file extensions, but in File Explorer the Options button under View is greyed out, and Folder Options is gone from the Control Panel. A policy value, NoFolderOptions, removes it; malware does this to keep its files hidden, and lock-down tools do it too. Remove the value, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/folder-options-missing/

## Files

- [`enable-folder-options.bat`](enable-folder-options.bat): the file that does the job. Double-click it.
- [`undo-enable-folder-options.bat`](undo-enable-folder-options.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/folder-options-missing/)).
3. Double-click `enable-folder-options.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-folder-options.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
