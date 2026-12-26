# Fix ERR_PROXY_CONNECTION_FAILED: Unable to Connect to Proxy

Windows is told to send all web traffic through a proxy that does not exist, usually left behind by malware, a VPN or an ad blocker. Turn it off in Settings by hand, or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/err-proxy-connection-failed-unable-to-connect-proxy-server/

## Files

- [`fix-proxy.bat`](fix-proxy.bat): the file that does the job. Double-click it.
- [`undo-proxy.bat`](undo-proxy.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/err-proxy-connection-failed-unable-to-connect-proxy-server/)).
3. Double-click `fix-proxy.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-proxy.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

Video: https://youtu.be/7wAUuKTNbcY

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
