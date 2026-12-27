# Fix Microsoft Store Error 0x80073D05: App Will Not Reinstall, Old App Data Is in the Way (Windows 10/11, 2 Ways)

Microsoft Store error 0x80073D05 appears when you install an app again after removing it: Windows cannot delete the old data folder that the app left behind. Remove that leftover folder by hand, or use one script that moves the leftover data folders of apps that are no longer installed into a backup folder, then install the app again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-0x80073d05/

## Files

- [`clear-old-app-data.bat`](clear-old-app-data.bat): the file that does the job. Double-click it.
- [`undo-clear-old-app-data.bat`](undo-clear-old-app-data.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-0x80073d05/)).
3. Double-click `clear-old-app-data.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-clear-old-app-data.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
