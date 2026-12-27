# Windows + V Not Working: Clipboard History Greyed Out in Settings (Windows 10/11, 2 Ways)

You press Windows + V to paste something you copied earlier, and nothing opens. In Settings, under System, Clipboard, the Clipboard history switch is off and greyed out, with a red line saying that some settings are managed by your organization. On your own PC there is no organization: a policy value, AllowClipboardHistory = 0, switches the history off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/clipboard-history-greyed-out/

## Files

- [`enable-clipboard-history.bat`](enable-clipboard-history.bat): the file that does the job. Double-click it.
- [`undo-enable-clipboard-history.bat`](undo-enable-clipboard-history.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/clipboard-history-greyed-out/)).
3. Double-click `enable-clipboard-history.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-clipboard-history.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
