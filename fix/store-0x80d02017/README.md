# Fix Microsoft Store Error 0x80D02017 / 0x80D05001: App Download Fails (Windows 10/11, 2 Ways)

Microsoft Store errors 0x80D02017 and 0x80D05001 are download errors: the Store finds the app, but the download does not start or breaks off. The download is done by the Delivery Optimization service. Clearing its cache and restarting the service, by hand or with one script, gets downloads going again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-0x80d02017/

## Files

- [`reset-store-downloads.bat`](reset-store-downloads.bat): the file that does the job. Double-click it.
- [`undo-reset-store-downloads.bat`](undo-reset-store-downloads.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-0x80d02017/)).
3. Double-click `reset-store-downloads.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-reset-store-downloads.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
