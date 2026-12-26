# Fix Error 0x800704b3: Windows Cannot Access the Shared Folder, "Network Provider Is Not Available" (Windows 10/11, 2 Ways)

Opening a shared folder fails with 0x800704b3 because the Workstation service, which Windows uses to open network shares, is disabled. Set it back by hand in Services, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/network-0x800704b3/

## Files

- [`fix-network-share.bat`](fix-network-share.bat): the file that does the job. Double-click it.
- [`undo-network-share.bat`](undo-network-share.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/network-0x800704b3/)).
3. Double-click `fix-network-share.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-network-share.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
