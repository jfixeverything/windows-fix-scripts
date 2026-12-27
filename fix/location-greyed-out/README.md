# Location Greyed Out: Cannot Turn On Location for Weather, Maps and Time Zone (Windows 10/11, 2 Ways)

Weather shows the wrong town, Maps cannot find you and the time zone does not set itself, because location is off. In Settings, under Privacy, Location, the Change button is greyed out, and a red line says that some settings are managed by your organization. On your own PC there is no organization: a policy value, DisableLocation, switches location off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/location-greyed-out/

## Files

- [`enable-location.bat`](enable-location.bat): the file that does the job. Double-click it.
- [`undo-enable-location.bat`](undo-enable-location.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/location-greyed-out/)).
3. Double-click `enable-location.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-location.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
