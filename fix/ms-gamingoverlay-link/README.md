# Fix "You'll Need a New App to Open This ms-gamingoverlay Link" Popup in Games (Windows 10/11, 2 Ways)

A popup interrupts your game: "You'll need a new app to open this ms-gamingoverlay link". Windows wants to open the Xbox Game Bar for a recording shortcut, but the Game Bar app was removed. If you do not use the Game Bar, the clean cure is to switch its game capture off, by hand or with one script; the popup stops.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/ms-gamingoverlay-link/

## Files

- [`turn-off-game-capture.bat`](turn-off-game-capture.bat): the file that does the job. Double-click it.
- [`undo-turn-off-game-capture.bat`](undo-turn-off-game-capture.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/ms-gamingoverlay-link/)).
3. Double-click `turn-off-game-capture.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-turn-off-game-capture.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
