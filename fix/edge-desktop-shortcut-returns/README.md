# Microsoft Edge Shortcut Keeps Coming Back on the Desktop After Updates? Stop It (Windows 10/11, 2 Ways)

You delete the Microsoft Edge shortcut from the desktop, and after the next Edge update it is back. The Edge updater creates it again every time. One policy value tells the updater not to create desktop shortcuts; set it by hand or with one script, then delete the shortcut one last time.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/edge-desktop-shortcut-returns/

## Files

- [`stop-edge-shortcut.bat`](stop-edge-shortcut.bat): the file that does the job. Double-click it.
- [`undo-stop-edge-shortcut.bat`](undo-stop-edge-shortcut.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/edge-desktop-shortcut-returns/)).
3. Double-click `stop-edge-shortcut.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-edge-shortcut.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
