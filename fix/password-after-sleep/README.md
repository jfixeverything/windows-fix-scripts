# Stop Windows Asking for Your Password After Sleep (Windows 10/11, 2 Ways)

Every time the PC wakes from sleep, Windows wants your password again. On a PC that never leaves your home, that is only annoying. One policy tells Windows not to ask on wake-up; set it by hand or with one script. Warning: anyone who opens the lid then gets straight to your desktop, so do not do this on a laptop you carry around or on a shared or office PC.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/password-after-sleep/

## Files

- [`no-password-after-sleep.bat`](no-password-after-sleep.bat): the file that does the job. Double-click it.
- [`undo-no-password-after-sleep.bat`](undo-no-password-after-sleep.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/password-after-sleep/)).
3. Double-click `no-password-after-sleep.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-no-password-after-sleep.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
