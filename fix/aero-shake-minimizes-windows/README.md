# All Windows Minimize When You Drag or Shake a Window? Turn Off Aero Shake (Windows 10/11, 2 Ways)

You grab a window by its title bar, move it a little back and forth, and every other window drops to the taskbar. That is a feature called Aero Shake, and on Windows 10 there is no switch for it in Settings. One value in your user profile turns it off; set it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/aero-shake-minimizes-windows/

## Files

- [`turn-off-aero-shake.bat`](turn-off-aero-shake.bat): the file that does the job. Double-click it.
- [`undo-turn-off-aero-shake.bat`](undo-turn-off-aero-shake.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/aero-shake-minimizes-windows/)).
3. Double-click `turn-off-aero-shake.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-turn-off-aero-shake.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
