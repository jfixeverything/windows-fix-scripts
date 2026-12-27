# Stop "You Have New Apps That Can Open This Type of File" Notification (Windows 10/11, 2 Ways)

You double-click a photo or a PDF, and before it opens a notification slides in: "You have new apps that can open this type of file". It comes after every program you install. One policy value switches that notification off for the whole PC; set it by hand or with one script. Your default apps are not changed.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/new-apps-can-open-this-file/

## Files

- [`stop-new-apps-popup.bat`](stop-new-apps-popup.bat): the file that does the job. Double-click it.
- [`undo-stop-new-apps-popup.bat`](undo-stop-new-apps-popup.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/new-apps-can-open-this-file/)).
3. Double-click `stop-new-apps-popup.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-new-apps-popup.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
