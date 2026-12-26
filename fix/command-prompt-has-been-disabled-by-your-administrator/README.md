# Fix: Command Prompt Has Been Disabled by Your Administrator

A policy value named DisableCMD blocks the command prompt. Delete it in Registry Editor, or with one script when batch files are still allowed.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/command-prompt-has-been-disabled-by-your-administrator/

## Files

- [`fix-cmd.bat`](fix-cmd.bat): the file that does the job. Double-click it.
- [`undo-cmd.bat`](undo-cmd.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/command-prompt-has-been-disabled-by-your-administrator/)).
3. Double-click `fix-cmd.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-cmd.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
