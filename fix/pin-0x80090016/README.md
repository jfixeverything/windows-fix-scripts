# Fix "Something Went Wrong and Your PIN Isn't Available" Error 0x80090016 (Windows 10/11, 2 Ways)

Something went wrong and your PIN isn't available, error 0x80090016 or 0xd0000225, means the folder where Windows keeps the PIN data is damaged. Sign in with your password, set that folder aside so Windows makes a fresh one, then create a new PIN. By hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/pin-0x80090016/

## Files

- [`reset-pin-data.bat`](reset-pin-data.bat): the file that does the job. Double-click it.
- [`undo-reset-pin-data.bat`](undo-reset-pin-data.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/pin-0x80090016/)).
3. Double-click `reset-pin-data.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-reset-pin-data.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
