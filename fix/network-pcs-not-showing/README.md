# Fix NAS or Other PCs Not Showing in Network in File Explorer (Windows 10/11, 2 Ways)

You open Network in File Explorer, and your NAS or the other PCs are gone, often after a Windows update, although you can still reach them by typing their address. Windows finds devices on the network with two services, Function Discovery Provider Host and Function Discovery Resource Publication. When they are disabled, the list stays empty and your own PC is invisible to the others. Switch them on by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/network-pcs-not-showing/

## Files

- [`start-network-discovery-services.bat`](start-network-discovery-services.bat): the file that does the job. Double-click it.
- [`undo-start-network-discovery-services.bat`](undo-start-network-discovery-services.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/network-pcs-not-showing/)).
3. Double-click `start-network-discovery-services.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-start-network-discovery-services.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
