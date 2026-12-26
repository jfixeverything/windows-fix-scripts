# How to Change Your DNS Server in Windows 10 and 11

Switch your PC from the provider's DNS server to Cloudflare, Google or Quad9, through the adapter settings or with a small script, and go back to automatic at any time.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/change-dns-server/

## Files

- [`change-dns.bat`](change-dns.bat): the file that does the job. Double-click it.
- [`undo-change-dns.bat`](undo-change-dns.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/change-dns-server/)).
3. Double-click `change-dns.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-change-dns.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
