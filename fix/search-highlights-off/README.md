# Remove the Picture From the Taskbar Search Box: Turn Off Search Highlights (Windows 10/11, 2 Ways)

A little picture appeared at the right end of the taskbar search box, it changes every day, and when you click into the box the panel is full of holidays, trivia and trending searches. That is "Search highlights". One value in your user profile switches it off; set it by hand or with one script, and the search box is plain again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/search-highlights-off/

## Files

- [`turn-off-search-highlights.bat`](turn-off-search-highlights.bat): the file that does the job. Double-click it.
- [`undo-turn-off-search-highlights.bat`](undo-turn-off-search-highlights.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/search-highlights-off/)).
3. Double-click `turn-off-search-highlights.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-turn-off-search-highlights.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
