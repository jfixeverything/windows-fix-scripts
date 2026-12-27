# Fix Thumbnails Not Showing in File Explorer: Pictures Show Only Icons (Windows 10/11, 2 Ways)

Your photo folder used to show small previews of every picture. Now every file shows the same generic icon, and you have to open each one to see what it is. The cause is one File Explorer option, "Always show icons, never thumbnails", which a cleanup tool or a tweak switched on. Switch it off, by hand or with one script, and the previews come back.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/thumbnails-not-showing/

## Files

- [`show-thumbnails.bat`](show-thumbnails.bat): the file that does the job. Double-click it.
- [`undo-show-thumbnails.bat`](undo-show-thumbnails.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/thumbnails-not-showing/)).
3. Double-click `show-thumbnails.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-show-thumbnails.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
