# Burn to Disc Option Missing: Windows Will Not Burn Files to a CD or DVD (Windows 10/11, 2 Ways)

You put a blank CD or DVD in the drive and want to copy files to it, but File Explorer has no Burn to disc button, and dragging files onto the drive does not start a burn. The burner itself is fine. A policy value, NoCDBurning, switches off the disc burning features of File Explorer. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/burn-to-disc-missing/

## Files

- [`enable-disc-burning.bat`](enable-disc-burning.bat): the file that does the job. Double-click it.
- [`undo-enable-disc-burning.bat`](undo-enable-disc-burning.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/burn-to-disc-missing/)).
3. Double-click `enable-disc-burning.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-disc-burning.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
