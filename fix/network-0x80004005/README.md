# Fix Error 0x80004005 Unspecified Error Opening a Shared Folder or NAS: Guest Access Is Blocked (Windows 10/11, 2 Ways)

Error 0x80004005, unspecified error, when you open a shared folder on a NAS, a router or an old PC, often means the share has no password and Windows blocks such guest access. The safe fix is to put a user name and password on the share. If the device cannot do that, you can allow guest access on this PC, by hand or with one script, knowing that it lowers protection.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/network-0x80004005/

## Files

- [`allow-guest-shares.bat`](allow-guest-shares.bat): the file that does the job. Double-click it.
- [`undo-allow-guest-shares.bat`](undo-allow-guest-shares.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/network-0x80004005/)).
3. Double-click `allow-guest-shares.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-guest-shares.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
