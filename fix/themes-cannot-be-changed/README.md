# Cannot Change the Theme: Themes Greyed Out in Personalization Settings (Windows 10/11, 2 Ways)

You want another theme, but in Settings, under Personalization, Themes, the themes are greyed out and clicking one does nothing, with a red line saying that some settings are managed by your organization. On your own PC there is no organization: a policy value, NoThemesTab, stops the theme from being changed. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/themes-cannot-be-changed/

## Files

- [`unlock-themes.bat`](unlock-themes.bat): the file that does the job. Double-click it.
- [`undo-unlock-themes.bat`](undo-unlock-themes.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/themes-cannot-be-changed/)).
3. Double-click `unlock-themes.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-unlock-themes.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
