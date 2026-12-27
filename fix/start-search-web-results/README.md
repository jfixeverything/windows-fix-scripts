# Remove Bing Web Results From Start Menu Search (Windows 10/11, 2 Ways)

You type the name of a file or a program into the Start menu, and Windows answers with web results from Bing; one wrong Enter and a browser opens. One policy value for your user account switches the web results off, so that search only shows what is on your PC. Set it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/start-search-web-results/

## Files

- [`remove-web-search.bat`](remove-web-search.bat): the file that does the job. Double-click it.
- [`undo-remove-web-search.bat`](undo-remove-web-search.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/start-search-web-results/)).
3. Double-click `remove-web-search.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-remove-web-search.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
