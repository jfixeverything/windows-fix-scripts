# Fix Error 0x80070043: The Network Name Cannot Be Found (Windows 10/11, 2 Ways)

Error 0x80070043, the network name cannot be found, appears when you open a shared folder or map a network drive. If the address is right, the list of network providers in the registry may be damaged: the entry for Windows file sharing is missing. Put it back by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/network-0x80070043/

## Files

- [`fix-network-providers.bat`](fix-network-providers.bat): the file that does the job. Double-click it.
- [`undo-network-providers.bat`](undo-network-providers.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/network-0x80070043/)).
3. Double-click `fix-network-providers.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-network-providers.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
