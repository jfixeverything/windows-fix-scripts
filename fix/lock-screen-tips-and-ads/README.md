# Remove Tips, Fun Facts and Ads From the Lock Screen (Windows 10/11, 2 Ways)

Before you can even sign in, the lock screen shows "fun facts", tips and now and then an advert for a Microsoft product. Windows delivers those texts over the internet. Two values in your user profile switch them off; set them by hand or with one script. Your lock screen picture is not changed.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/lock-screen-tips-and-ads/

## Files

- [`remove-lock-screen-tips.bat`](remove-lock-screen-tips.bat): the file that does the job. Double-click it.
- [`undo-remove-lock-screen-tips.bat`](undo-remove-lock-screen-tips.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/lock-screen-tips-and-ads/)).
3. Double-click `remove-lock-screen-tips.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-remove-lock-screen-tips.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
