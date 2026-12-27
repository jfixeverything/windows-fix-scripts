# Stop Microsoft Store Updating Apps Automatically in the Background (Windows 10/11 Pro, 2 Ways)

The disk is busy, the internet is slow, and the cause is the Microsoft Store downloading app updates in the background, including apps you never use. One policy value switches the automatic app updates off; set it by hand or with one script. You can still update any app by hand in the Store. The policy is honoured on Windows Pro editions.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-auto-updates-off/

## Files

- [`stop-store-auto-updates.bat`](stop-store-auto-updates.bat): the file that does the job. Double-click it.
- [`undo-stop-store-auto-updates.bat`](undo-stop-store-auto-updates.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-auto-updates-off/)).
3. Double-click `stop-store-auto-updates.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-store-auto-updates.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
