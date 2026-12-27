# No Notifications: "Get Notifications From Apps and Other Senders" Greyed Out (Windows 10/11, 2 Ways)

No pop-up notifications appear any more: no new mail, no reminders, no messages. In Settings, under System, Notifications and actions, the switch Get notifications from apps and other senders is off and greyed out. A policy value, NoToastApplicationNotification, switches the pop-ups off and locks the switch. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/notifications-switch-greyed-out/

## Files

- [`enable-notifications.bat`](enable-notifications.bat): the file that does the job. Double-click it.
- [`undo-enable-notifications.bat`](undo-enable-notifications.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/notifications-switch-greyed-out/)).
3. Double-click `enable-notifications.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-notifications.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
