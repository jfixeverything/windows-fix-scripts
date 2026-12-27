# Fix Error 0x800F081F: .NET Framework 3.5 Will Not Install, Source Files Could Not Be Found (Windows 10/11, 2 Ways)

Error 0x800F081F means Windows could not find the source files for a feature such as .NET Framework 3.5. Often a leftover policy tells Windows to look in a place that no longer exists. Remove it by hand or with one script, then install again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/dotnet-0x800f081f/

## Files

- [`fix-feature-source.bat`](fix-feature-source.bat): the file that does the job. Double-click it.
- [`undo-feature-source.bat`](undo-feature-source.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/dotnet-0x800f081f/)).
3. Double-click `fix-feature-source.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-feature-source.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
