# Stop Delivery Optimization Using Your Internet: Windows Uploads Updates to Other PCs (Windows 10/11, 2 Ways)

The internet is slow, and Task Manager shows "Service Host: Delivery Optimization" busy on the network. Windows does not only download updates from Microsoft: by default it also shares them with other PCs, on your network and sometimes on the internet, using your upload. One policy value tells Windows to fetch updates from Microsoft only; set it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/delivery-optimization-off/

## Files

- [`stop-update-sharing.bat`](stop-update-sharing.bat): the file that does the job. Double-click it.
- [`undo-stop-update-sharing.bat`](undo-stop-update-sharing.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/delivery-optimization-off/)).
3. Double-click `stop-update-sharing.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-stop-update-sharing.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
