# Fix Error 0x800704EC: Windows Defender Is Turned Off by Group Policy (Windows 10/11, 2 Ways)

Error 0x800704EC says Windows Defender is blocked by group policy. On a home PC that is a leftover registry policy, from an old antivirus, a tweak tool or malware. Remove it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/defender-0x800704ec/

## Files

- [`fix-defender-policy.bat`](fix-defender-policy.bat): the file that does the job. Double-click it.
- [`undo-defender-policy.bat`](undo-defender-policy.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/defender-0x800704ec/)).
3. Double-click `fix-defender-policy.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-defender-policy.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
