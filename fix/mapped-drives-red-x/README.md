# Fix Mapped Network Drives Show a Red X After Every Restart: "Could Not Reconnect All Network Drives" (Windows 10/11, 2 Ways)

After every restart Windows says "Could not reconnect all network drives", and the mapped drives show a red X until you click them. Windows signs you in before the network is ready, so the drives cannot reconnect in time. One policy makes Windows wait for the network at sign-in; set it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/mapped-drives-red-x/

## Files

- [`wait-for-network-at-logon.bat`](wait-for-network-at-logon.bat): the file that does the job. Double-click it.
- [`undo-wait-for-network-at-logon.bat`](undo-wait-for-network-at-logon.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/mapped-drives-red-x/)).
3. Double-click `wait-for-network-at-logon.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-wait-for-network-at-logon.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
