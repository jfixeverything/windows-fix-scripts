# Windows + L Not Working: Cannot Lock the PC, Lock Missing From Ctrl+Alt+Del (Windows 10/11, 2 Ways)

You press Windows + L to lock the PC before you walk away, and nothing happens. Lock is also missing from the Ctrl+Alt+Del screen and from the user menu in Start. The cause is a policy value, DisableLockWorkstation, left behind by a tweak tool or an old company setting. Remove it, by hand or with one script, and locking works again at once.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/win-l-lock-not-working/

## Files

- [`enable-lock.bat`](enable-lock.bat): the file that does the job. Double-click it.
- [`undo-enable-lock.bat`](undo-enable-lock.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/win-l-lock-not-working/)).
3. Double-click `enable-lock.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-lock.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
