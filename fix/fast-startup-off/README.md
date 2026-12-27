# Turn Off Fast Startup: Shut Down Is Not a Real Shutdown, Problems Come Back After Every Start (Windows 10/11, 2 Ways)

You shut the PC down every evening, yet problems survive: the uptime counts for days, updates do not finish, USB devices or the network act up after starting, a second operating system finds the Windows drive locked. The reason is Fast Startup. With it, Shut down only hibernates Windows itself instead of really closing it. Switch Fast Startup off by hand or with one script, and Shut down is a real shutdown again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/fast-startup-off/

## Files

- [`turn-off-fast-startup.bat`](turn-off-fast-startup.bat): the file that does the job. Double-click it.
- [`undo-turn-off-fast-startup.bat`](undo-turn-off-fast-startup.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/fast-startup-off/)).
3. Double-click `turn-off-fast-startup.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-turn-off-fast-startup.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
