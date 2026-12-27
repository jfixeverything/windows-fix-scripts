# Fix Windows Defender Definition Update Failed: Error 0x8050800C / 0x80070643 (Windows 10/11, 2 Ways)

Windows Security says the protection definitions could not be updated, with code 0x8050800C, or Windows Update keeps failing on "Security Intelligence Update for Microsoft Defender Antivirus" with 0x80070643. The downloaded definition files are damaged. Defender's own command-line tool can throw them away and fetch a fresh set; do it by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/defender-0x8050800c/

## Files

- [`refresh-defender-definitions.bat`](refresh-defender-definitions.bat): the file that does the job. Double-click it.
- [`undo-refresh-defender-definitions.bat`](undo-refresh-defender-definitions.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/defender-0x8050800c/)).
3. Double-click `refresh-defender-definitions.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-refresh-defender-definitions.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
