# Fix Error 0x800F0954: .NET Framework 3.5, RSAT or Language Pack Will Not Install (Windows 10/11, 2 Ways)

Error 0x800F0954 appears when you add an optional Windows feature such as .NET Framework 3.5, RSAT or a language pack on a PC that gets its updates from a company update server. That server does not carry optional features. Tell Windows to fetch them from Windows Update, by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/feature-0x800f0954/

## Files

- [`fix-optional-features.bat`](fix-optional-features.bat): the file that does the job. Double-click it.
- [`undo-optional-features.bat`](undo-optional-features.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/feature-0x800f0954/)).
3. Double-click `fix-optional-features.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-optional-features.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
