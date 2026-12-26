# How to See Which Ports Are Open and What Program Uses Them

List every listening port on your PC with the program behind it: netstat by hand, or a read-only script that adds the program and service names and shows which ports are reachable from other computers.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/check-open-ports-and-which-program-uses-them/

## Files

- [`open-ports.bat`](open-ports.bat): the file that does the job. Double-click it.
- [`undo-open-ports.bat`](undo-open-ports.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/check-open-ports-and-which-program-uses-them/)).
3. Double-click `open-ports.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-open-ports.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
