# Fix Microsoft Store Error 0x80072EFD: Check Your Connection, Store Cannot Connect (Windows 10/11, 2 Ways)

Microsoft Store error 0x80072EFD means the Store cannot reach its servers although the internet works. A common cause is a leftover proxy setting: Windows sends the Store's traffic to a proxy server that no longer exists. Switch the proxy off by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-0x80072efd/

## Files

- [`switch-proxy-off.bat`](switch-proxy-off.bat): the file that does the job. Double-click it.
- [`undo-switch-proxy-off.bat`](undo-switch-proxy-off.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-0x80072efd/)).
3. Double-click `switch-proxy-off.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-switch-proxy-off.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
