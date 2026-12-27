# Customize Tab Missing in Folder Properties: Cannot Change a Folder Icon or Picture (Windows 10/11, 2 Ways)

You want another icon or picture for a folder. Guides say: right-click the folder, Properties, Customize, Change Icon. But on your PC the Customize tab is not there. A policy value, NoCustomizeThisFolder, removes the Customize tab from folder properties. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/customize-tab-missing/

## Files

- [`show-customize-tab.bat`](show-customize-tab.bat): the file that does the job. Double-click it.
- [`undo-show-customize-tab.bat`](undo-show-customize-tab.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/customize-tab-missing/)).
3. Double-click `show-customize-tab.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-customize-tab.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
