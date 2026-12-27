# Fix Windows Update Error 0x8024402c: Cannot Find the Update Server (Windows 10/11, 2 Ways)

Windows Update error 0x8024402c means Windows cannot find the update server, usually because of a leftover proxy setting for Windows services. Reset it to direct access by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x8024402c/

## Files

- [`fix-update-proxy.bat`](fix-update-proxy.bat): the file that does the job. Double-click it.
- [`undo-update-proxy.bat`](undo-update-proxy.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x8024402c/)).
3. Double-click `fix-update-proxy.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-update-proxy.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
