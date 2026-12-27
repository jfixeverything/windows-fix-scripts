# Notifications Not Showing on the Lock Screen: "Show Notifications on the Lock Screen" Greyed Out (Windows 10/11, 2 Ways)

New mail, messages and reminders no longer appear while the PC is locked, so you miss them until you sign in. In Settings, under System, Notifications, the box Show notifications on the lock screen is unticked and greyed out. A policy value, DisableLockScreenAppNotifications, switches app notifications on the lock screen off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/lock-screen-notifications-off/

## Files

- [`enable-lock-screen-notifications.bat`](enable-lock-screen-notifications.bat): the file that does the job. Double-click it.
- [`undo-enable-lock-screen-notifications.bat`](undo-enable-lock-screen-notifications.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/lock-screen-notifications-off/)).
3. Double-click `enable-lock-screen-notifications.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-lock-screen-notifications.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
