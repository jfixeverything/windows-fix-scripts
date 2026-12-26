# How to Turn Off AutoPlay in Windows 10 and 11

Stop Windows reacting by itself when you plug in a USB stick, memory card or phone: switch AutoPlay off in Settings or with a small script, and switch it back on the same way.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/turn-off-autoplay/

## Files

- [`autoplay.bat`](autoplay.bat): the file that does the job. Double-click it.
- [`undo-autoplay.bat`](undo-autoplay.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/turn-off-autoplay/)).
3. Double-click `autoplay.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-autoplay.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
