# Stop Microsoft Edge Running in the Background and Starting With Windows (Windows 10/11, 2 Ways)

You never opened Microsoft Edge, or you closed it long ago, and Task Manager still shows a row of msedge.exe processes using memory. Two Edge features cause it: Startup boost starts Edge together with Windows, and background mode keeps it running after you close the window. Two policy values switch both off; set them by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/edge-runs-in-background/

## Files

- [`stop-edge-background.bat`](stop-edge-background.bat): the file that does the job. Double-click it.
- [`undo-stop-edge-background.bat`](undo-stop-edge-background.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/edge-runs-in-background/)).
3. Double-click `stop-edge-background.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-edge-background.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
