# Fix Error 0x80070035: The Network Path Was Not Found (Windows 10/11, 2 Ways)

Error 0x80070035, the network path was not found, appears when you open another PC or a shared folder on your network. Often the small Windows services that find other PCs by name are disabled. Switch them back on by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/network-0x80070035/

## Files

- [`fix-network-path.bat`](fix-network-path.bat): the file that does the job. Double-click it.
- [`undo-network-path.bat`](undo-network-path.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/network-0x80070035/)).
3. Double-click `fix-network-path.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-network-path.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
