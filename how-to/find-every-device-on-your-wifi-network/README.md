# How to See Every Device on Your Wi-Fi Network in Windows

See which devices are connected to your home network from any Windows PC, without installing a scanner: arp -a by hand, or a script that pings your own network and prints a clean list with names.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/find-every-device-on-your-wifi-network/

## Files

- [`network-devices.bat`](network-devices.bat): the file that does the job. Double-click it.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/find-every-device-on-your-wifi-network/)).
3. Double-click `network-devices.bat`. If Windows asks for administrator rights, choose Yes.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
