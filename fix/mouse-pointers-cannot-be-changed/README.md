# Cannot Change the Mouse Pointer: Pointers Tab Missing or Cursor Scheme Locked (Windows 10/11, 2 Ways)

You want a bigger or different mouse pointer, but in Mouse Properties the Pointers tab is missing, and in Settings, under Themes, Mouse cursor does nothing. On your own PC nobody should lock that: a policy value, NoChangingMousePointers, stops the pointer scheme from being changed. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/mouse-pointers-cannot-be-changed/

## Files

- [`unlock-mouse-pointers.bat`](unlock-mouse-pointers.bat): the file that does the job. Double-click it.
- [`undo-unlock-mouse-pointers.bat`](undo-unlock-mouse-pointers.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/mouse-pointers-cannot-be-changed/)).
3. Double-click `unlock-mouse-pointers.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-unlock-mouse-pointers.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
