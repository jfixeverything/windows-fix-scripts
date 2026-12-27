# F8 Does Not Work in Windows 10/11? Bring Back the F8 Advanced Boot Options Menu for Safe Mode (2 Ways)

On Windows 7 you pressed F8 while the PC started and got the boot menu with Safe Mode. On Windows 10 and 11, F8 does nothing: Microsoft switched the menu off to make starting faster. One setting in the boot configuration brings the classic F8 menu back, which is worth doing before trouble starts. Set it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/f8-boot-menu/

## Files

- [`enable-f8-menu.bat`](enable-f8-menu.bat): the file that does the job. Double-click it.
- [`undo-enable-f8-menu.bat`](undo-enable-f8-menu.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/f8-boot-menu/)).
3. Double-click `enable-f8-menu.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-f8-menu.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
