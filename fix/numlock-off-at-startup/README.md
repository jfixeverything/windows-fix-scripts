# Fix Num Lock Turns Off at Every Startup: Keep Num Lock On at the Sign-In Screen (Windows 10/11, 2 Ways)

Your PIN or password has digits, you type it on the number pad at the sign-in screen, and nothing arrives: Num Lock is off again, at every start. Windows keeps the keyboard state for the sign-in screen in one registry value, and its default leaves Num Lock off. Set that value to 2, by hand or with one script, and Num Lock is on when the PC starts.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/numlock-off-at-startup/

## Files

- [`numlock-on-at-startup.bat`](numlock-on-at-startup.bat): the file that does the job. Double-click it.
- [`undo-numlock-on-at-startup.bat`](undo-numlock-on-at-startup.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/numlock-off-at-startup/)).
3. Double-click `numlock-on-at-startup.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-numlock-on-at-startup.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
