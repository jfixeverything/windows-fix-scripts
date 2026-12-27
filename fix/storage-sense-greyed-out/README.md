# Storage Sense Greyed Out: Cannot Turn On Automatic Disk Cleanup (Windows 10/11, 2 Ways)

The disk keeps filling up with temporary files, and you want Windows to clean it by itself. But in Settings, under System, Storage, the Storage Sense switch is off and greyed out, with a red line saying that some settings are managed by your organization. On your own PC there is no organization: a policy value, AllowStorageSenseGlobal = 0, switches Storage Sense off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/storage-sense-greyed-out/

## Files

- [`enable-storage-sense.bat`](enable-storage-sense.bat): the file that does the job. Double-click it.
- [`undo-enable-storage-sense.bat`](undo-enable-storage-sense.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/storage-sense-greyed-out/)).
3. Double-click `enable-storage-sense.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-storage-sense.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
