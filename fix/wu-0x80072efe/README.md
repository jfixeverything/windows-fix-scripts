# Fix Windows Update Error 0x80072efe / 0x80072efd: Connection Was Interrupted (Windows 10/11, 2 Ways)

Windows Update errors 0x80072efe and 0x80072efd mean the secure connection to Microsoft was cut off. One cause that survives every router restart: the TLS 1.2 security protocol is switched off in the registry. Switch it back on by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/wu-0x80072efe/

## Files

- [`fix-tls-12.bat`](fix-tls-12.bat): the file that does the job. Double-click it.
- [`undo-tls-12.bat`](undo-tls-12.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/wu-0x80072efe/)).
3. Double-click `fix-tls-12.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-tls-12.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
