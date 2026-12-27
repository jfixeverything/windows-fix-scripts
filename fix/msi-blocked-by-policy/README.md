# Fix "The System Administrator Has Set Policies to Prevent This Installation" (Windows 10/11, 2 Ways)

You start a setup file, and Windows Installer refuses: "The system administrator has set policies to prevent this installation." On your own PC there is no administrator but you: a tweak tool, an old company setting or malware left the policy DisableMSI behind, and it blocks every MSI installer. Remove that value, by hand or with one script, and setups run again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/msi-blocked-by-policy/

## Files

- [`allow-msi-installs.bat`](allow-msi-installs.bat): the file that does the job. Double-click it.
- [`undo-allow-msi-installs.bat`](undo-allow-msi-installs.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/msi-blocked-by-policy/)).
3. Double-click `allow-msi-installs.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-allow-msi-installs.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
