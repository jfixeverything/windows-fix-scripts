# Clock Missing From the Taskbar: Time and Date Not Showing, Switch Greyed Out (Windows 10/11, 2 Ways)

The time and date at the right end of the taskbar are gone. In Settings, under Turn system icons on or off, the Clock switch is off and greyed out, so you cannot switch it back on. A policy value, HideClock, hides the clock and locks that switch. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/clock-missing-from-taskbar/

## Files

- [`show-taskbar-clock.bat`](show-taskbar-clock.bat): the file that does the job. Double-click it.
- [`undo-show-taskbar-clock.bat`](undo-show-taskbar-clock.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/clock-missing-from-taskbar/)).
3. Double-click `show-taskbar-clock.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-taskbar-clock.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
