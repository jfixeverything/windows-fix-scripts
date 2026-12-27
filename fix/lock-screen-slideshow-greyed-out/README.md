# Lock Screen Slideshow Not Working: Slideshow Option Greyed Out in Settings (Windows 10/11, 2 Ways)

You want your own photos to play as a slideshow on the lock screen, but in Settings, under Personalization, Lock screen, the Slideshow choice cannot be selected, and a red line says that some settings are managed by your organization. On your own PC there is no organization: a policy value, NoLockScreenSlideshow, switches the slideshow off. Remove it, by hand or with one script, then sign out and in again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/lock-screen-slideshow-greyed-out/

## Files

- [`enable-lock-screen-slideshow.bat`](enable-lock-screen-slideshow.bat): the file that does the job. Double-click it.
- [`undo-enable-lock-screen-slideshow.bat`](undo-enable-lock-screen-slideshow.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/lock-screen-slideshow-greyed-out/)).
3. Double-click `enable-lock-screen-slideshow.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-lock-screen-slideshow.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
