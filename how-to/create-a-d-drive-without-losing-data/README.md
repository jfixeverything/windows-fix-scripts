# How to Create a D Drive From C Drive Without Losing Data

Shrink the C: drive in Disk Management and turn the free space into a new drive D:, by hand and with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/how-to/create-a-d-drive-without-losing-data/

## Files

- [`create-d-drive.bat`](create-d-drive.bat): the file that does the job. Double-click it.
- [`undo-create-d-drive.bat`](undo-create-d-drive.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/how-to/create-a-d-drive-without-losing-data/)).
3. Double-click `create-d-drive.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-create-d-drive.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
