# Fix Microsoft Store Error 0x800706D9: App Will Not Install, Firewall Service Is Off (Windows 10/11, 2 Ways)

Microsoft Store error 0x800706D9 appears when you install an app while the Windows Defender Firewall service is stopped or disabled. The Store needs that service to add the firewall rules of the new app. Start the service by hand or with one script, then install the app again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-0x800706d9/

## Files

- [`start-firewall-service.bat`](start-firewall-service.bat): the file that does the job. Double-click it.
- [`undo-start-firewall-service.bat`](undo-start-firewall-service.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-0x800706d9/)).
3. Double-click `start-firewall-service.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-start-firewall-service.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
