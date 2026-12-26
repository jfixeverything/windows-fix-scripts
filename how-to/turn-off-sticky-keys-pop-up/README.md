# How to Turn Off the Sticky Keys Pop-Up for Good

Pressing Shift five times opens the Sticky Keys question. Switch off the Sticky Keys, Filter Keys and Toggle Keys shortcuts in Settings, or with a script that works at once.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/turn-off-sticky-keys-pop-up/

## Files

- [`sticky-keys-off.bat`](sticky-keys-off.bat): the file that does the job. Double-click it.
- [`undo-sticky-keys-off.bat`](undo-sticky-keys-off.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/turn-off-sticky-keys-pop-up/)).
3. Double-click `sticky-keys-off.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-sticky-keys-off.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
