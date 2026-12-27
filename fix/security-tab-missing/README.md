# Security Tab Missing in File and Folder Properties: Cannot Change Permissions (Windows 10/11, 2 Ways)

You open the Properties of a file or folder to change its permissions or take ownership, and there is no Security tab: only General, Sharing, Previous Versions and Customize. On an NTFS drive that tab should be there. A policy value, NoSecurityTab, hides it. Remove the value, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/security-tab-missing/

## Files

- [`restore-security-tab.bat`](restore-security-tab.bat): the file that does the job. Double-click it.
- [`undo-restore-security-tab.bat`](undo-restore-security-tab.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/security-tab-missing/)).
3. Double-click `restore-security-tab.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-restore-security-tab.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
