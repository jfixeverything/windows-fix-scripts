# Fix Windows Settings Will Not Open or Closes at Once (Windows 10/11, 2 Ways)

You click Settings, and nothing happens, or the window flashes and closes at once. The Settings app is a built-in app like any other, and its registration for your account can break. Registering it again, by hand or with one script, brings it back without touching any of your settings.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/settings-app-wont-open/

## Files

- [`repair-settings-app.bat`](repair-settings-app.bat): the file that does the job. Double-click it.
- [`undo-repair-settings-app.bat`](undo-repair-settings-app.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/settings-app-wont-open/)).
3. Double-click `repair-settings-app.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-repair-settings-app.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
