# Fix Microsoft Store Error 0x80073D02: App Cannot Update Because It Is Still Running (Windows 10/11, 2 Ways)

Microsoft Store error 0x80073D02 means the app you are updating is still running, so Windows cannot replace its files. Closing the window is not enough: Store apps keep running in the background. End the app with a command, or use one script that ends all Store apps that are still running, then update again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-0x80073d02/

## Files

- [`close-store-apps.bat`](close-store-apps.bat): the file that does the job. Double-click it.
- [`undo-close-store-apps.bat`](undo-close-store-apps.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-0x80073d02/)).
3. Double-click `close-store-apps.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-close-store-apps.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
