# Fix Microsoft Store Error 0x8000FFFF (also 0x80073CF0, 0x80073CF3, 0x803F8001): Reset the Store (Windows 10/11, 2 Ways)

Microsoft Store error 0x8000FFFF, and its relatives 0x80073CF0, 0x80073CF3, 0x80073CFA and 0x803F8001, usually come from a damaged Store cache or a broken registration of the Store app itself. Reset the Store cache with the built-in wsreset tool, or use one script that clears the cache and registers the Store again.

**Full guide with screenshots, the steps by hand, and the video:** https://jfixeverything.com/fix/store-0x8000ffff/

## Files

- [`reset-store.bat`](reset-store.bat): the file that does the job. Double-click it.
- [`undo-reset-store.bat`](undo-reset-store.bat): puts back what the first file changed, if something goes wrong.

## How to use

1. Read the file first. It is plain text, and lines that start with `rem` are comments.
2. Download both files into the same folder (or get them as one zip from the [guide](https://jfixeverything.com/fix/store-0x8000ffff/)).
3. Double-click `reset-store.bat`. If Windows asks for administrator rights, choose Yes.
4. If anything is worse afterwards, double-click `undo-reset-store.bat` from the same folder. It reads what the fix saved there.

Tested on Windows 10 Pro 22H2. Works the same on Windows 10 and 11.

---
Part of [JFix Everything](https://jfixeverything.com/): Windows problems, fixed step by step.
