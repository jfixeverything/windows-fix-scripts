# Remove News and Interests (Weather Widget) From the Taskbar for Good (Windows 10, 2 Ways)

The weather and news widget sits on the Windows 10 taskbar, pops open when the mouse only passes over it, and comes back after updates. One policy value removes News and interests for every user of the PC, and it stays removed. Set it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/remove-news-and-interests/

## Files

- [`remove-news-and-interests.bat`](remove-news-and-interests.bat): the file that does the job. Double-click it.
- [`undo-remove-news-and-interests.bat`](undo-remove-news-and-interests.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/remove-news-and-interests/)).
3. Double-click `remove-news-and-interests.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-remove-news-and-interests.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
