# Fix Error 0x800B0109: A Certificate Chain Was Not Trusted, Windows Update and Installers (Windows 10/11, 2 Ways)

Error 0x800B0109 in Windows Update or an installer means Windows could not trust the certificate that signs the file. Windows normally fetches missing root certificates by itself; a policy can switch that off. Switch it back on by hand or with one script.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/cert-0x800b0109/

## Files

- [`fix-root-certificates.bat`](fix-root-certificates.bat): the file that does the job. Double-click it.
- [`undo-root-certificates.bat`](undo-root-certificates.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/cert-0x800b0109/)).
3. Double-click `fix-root-certificates.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-root-certificates.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Enterprise LTSC 2021. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
