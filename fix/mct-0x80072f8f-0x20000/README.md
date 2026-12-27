# Fix Media Creation Tool Error 0x80072F8F - 0x20000: There Was a Problem Running This Tool (Windows 10/11, 2 Ways)

The Windows Media Creation Tool stops with "There was a problem running this tool" and code 0x80072F8F - 0x20000 when it cannot make a secure connection to Microsoft. The usual cause: the security protocol TLS 1.2 is switched off for the whole PC in the registry, often by an old hardening or tuning guide. Switch TLS 1.2 back on by hand or with one script, restart, and run the tool again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/mct-0x80072f8f-0x20000/

## Files

- [`enable-tls12-system.bat`](enable-tls12-system.bat): the file that does the job. Double-click it.
- [`undo-enable-tls12-system.bat`](undo-enable-tls12-system.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/mct-0x80072f8f-0x20000/)).
3. Double-click `enable-tls12-system.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-tls12-system.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
