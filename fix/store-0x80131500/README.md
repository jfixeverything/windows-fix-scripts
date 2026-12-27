# Fix Microsoft Store Error 0x80131500: Try That Again, Page Could Not Be Loaded (Windows 10/11, 2 Ways)

The Microsoft Store shows Try that again, page could not be loaded, with code 0x80131500, when it cannot make a secure connection. A common cause: TLS 1.2 is switched off in Internet Options, so Windows may only use old security protocols that the Store refuses. Switch TLS 1.2 back on by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-0x80131500/

## Files

- [`enable-tls12.bat`](enable-tls12.bat): the file that does the job. Double-click it.
- [`undo-enable-tls12.bat`](undo-enable-tls12.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-0x80131500/)).
3. Double-click `enable-tls12.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-tls12.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
