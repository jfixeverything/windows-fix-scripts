# Stop Windows Installing Suggested Apps and Showing Ads in the Start Menu (Windows 10/11, 2 Ways)

Games and apps you never asked for appear in the Start menu, and "Suggested" entries advertise more of them. Windows does this through a feature called Content Delivery Manager. Three values in your user profile switch it off: no more silently installed apps, no more suggestions in Start. Set them by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/start-menu-suggested-apps/

## Files

- [`stop-suggested-apps.bat`](stop-suggested-apps.bat): the file that does the job. Double-click it.
- [`undo-stop-suggested-apps.bat`](undo-stop-suggested-apps.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/start-menu-suggested-apps/)).
3. Double-click `stop-suggested-apps.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-suggested-apps.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
