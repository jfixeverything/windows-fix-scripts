# Fix DNS Server Not Responding: DNS_PROBE_FINISHED_BAD_CONFIG

The network adapter points at a DNS server that does not answer, so no website name can be looked up even though the connection works. Set DNS back to automatic by hand, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/dns-server-not-responding-dns-probe-finished-bad-config/

## Files

- [`fix-dns.bat`](fix-dns.bat): the file that does the job. Double-click it.
- [`undo-dns.bat`](undo-dns.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/dns-server-not-responding-dns-probe-finished-bad-config/)).
3. Double-click `fix-dns.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-dns.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
