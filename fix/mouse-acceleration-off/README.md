# Turn Off Mouse Acceleration (Enhance Pointer Precision) for Games (Windows 10/11, 2 Ways)

In games your aim feels different every time: move the mouse fast and the pointer travels far, move it slowly over the same distance and it travels less. That is mouse acceleration, which Windows calls "Enhance pointer precision", and it is on by default. Three values in your user profile switch it off; set them by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/mouse-acceleration-off/

## Files

- [`turn-off-mouse-acceleration.bat`](turn-off-mouse-acceleration.bat): the file that does the job. Double-click it.
- [`undo-turn-off-mouse-acceleration.bat`](undo-turn-off-mouse-acceleration.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/mouse-acceleration-off/)).
3. Double-click `turn-off-mouse-acceleration.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-turn-off-mouse-acceleration.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
