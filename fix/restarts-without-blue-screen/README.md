# PC Restarts by Itself With No Blue Screen? Turn Off Automatic Restart and Read the Stop Code (Windows 10/11, 2 Ways)

Your PC suddenly restarts in the middle of work, with no error message. Often there was a blue screen, but Windows restarted so fast that you never saw it. Switch off "Automatically restart" after a system failure, by hand or with one script, and the next crash stays on screen so you can read the stop code.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/restarts-without-blue-screen/

## Files

- [`stop-restart-after-crash.bat`](stop-restart-after-crash.bat): the file that does the job. Double-click it.
- [`undo-stop-restart-after-crash.bat`](undo-stop-restart-after-crash.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/restarts-without-blue-screen/)).
3. Double-click `stop-restart-after-crash.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-restart-after-crash.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
