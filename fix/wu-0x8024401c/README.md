# Fix Windows Update Error 0x8024401c / 0x80244022: Update Server Does Not Answer (Windows 10/11, 2 Ways)

Windows Update errors 0x8024401c and 0x80244022 mean the update server did not answer. On a PC that once belonged to a company, a leftover policy still sends Windows to the company's old update server. Remove it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x8024401c/

## Files

- [`fix-update-server.bat`](fix-update-server.bat): the file that does the job. Double-click it.
- [`undo-update-server.bat`](undo-update-server.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x8024401c/)).
3. Double-click `fix-update-server.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-update-server.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
