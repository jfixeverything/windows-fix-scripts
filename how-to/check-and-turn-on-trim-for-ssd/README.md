# How to Check and Turn On TRIM for Your SSD in Windows

TRIM keeps an SSD fast by telling it which data is deleted. Check whether it is on and switch it on with fsutil by hand, or with a script that also lists which of your drives are SSDs.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/check-and-turn-on-trim-for-ssd/

## Files

- [`ssd-trim.bat`](ssd-trim.bat): the file that does the job. Double-click it.
- [`undo-ssd-trim.bat`](undo-ssd-trim.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/check-and-turn-on-trim-for-ssd/)).
3. Double-click `ssd-trim.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-ssd-trim.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
