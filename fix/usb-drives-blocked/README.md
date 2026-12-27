# USB Flash Drive Not Showing Up on One PC? USB Storage Is Disabled (USBSTOR) (Windows 10/11, 2 Ways)

You plug in a USB stick or an external disk: nothing. No drive letter, no sound, while the same stick works on every other PC, and mouse and keyboard work fine on this one. Somebody or something switched off the Windows driver for USB storage, a common lock on office PCs. Its start value is 4 instead of 3; set it back by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/usb-drives-blocked/

## Files

- [`enable-usb-storage.bat`](enable-usb-storage.bat): the file that does the job. Double-click it.
- [`undo-enable-usb-storage.bat`](undo-enable-usb-storage.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/usb-drives-blocked/)).
3. Double-click `enable-usb-storage.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-enable-usb-storage.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
