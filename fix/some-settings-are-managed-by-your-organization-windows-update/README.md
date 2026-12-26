# Fix: Some Settings Are Managed by Your Organization

Leftover policy values make Windows Update say it is managed by an organization and switch off automatic updates. Delete the policy key in Registry Editor, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/some-settings-are-managed-by-your-organization-windows-update/

## Files

- [`fix-wu-policy.bat`](fix-wu-policy.bat): the file that does the job. Double-click it.
- [`undo-wu-policy.bat`](undo-wu-policy.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/some-settings-are-managed-by-your-organization-windows-update/)).
3. Double-click `fix-wu-policy.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-wu-policy.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
