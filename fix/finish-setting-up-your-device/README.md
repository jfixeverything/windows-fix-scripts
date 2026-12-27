# Stop the "Let's Finish Setting Up Your Device" Screen After Updates (Windows 10/11, 2 Ways)

You sign in, and instead of your desktop a full blue screen says "Let's finish setting up your device" and walks you through Microsoft account, OneDrive and Office offers. You skip it, and after the next update it is back. One value in your user profile switches that screen off; set it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/finish-setting-up-your-device/

## Files

- [`stop-finish-setup-screen.bat`](stop-finish-setup-screen.bat): the file that does the job. Double-click it.
- [`undo-stop-finish-setup-screen.bat`](undo-stop-finish-setup-screen.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/finish-setting-up-your-device/)).
3. Double-click `stop-finish-setup-screen.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-finish-setup-screen.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
