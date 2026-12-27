# Stop the Sticky Keys Popup When You Press Shift 5 Times (Windows 10/11, 2 Ways)

In the middle of a game you press Shift a few times quickly, the game drops to the desktop, and Windows asks: "Do you want to turn on Sticky Keys?" The five-times-Shift shortcut is stored in one value of your user profile. Change it from 510 to 506, by hand or with one script, and the popup never comes again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/sticky-keys-popup/

## Files

- [`stop-sticky-keys-popup.bat`](stop-sticky-keys-popup.bat): the file that does the job. Double-click it.
- [`undo-stop-sticky-keys-popup.bat`](undo-stop-sticky-keys-popup.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/sticky-keys-popup/)).
3. Double-click `stop-sticky-keys-popup.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-sticky-keys-popup.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
