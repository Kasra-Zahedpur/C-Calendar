# ccal

[![CI](https://github.com/YOUR_USERNAME/ccal/actions/workflows/ci.yml/badge.svg)](https://github.com/YOUR_USERNAME/ccal/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

A small command-line calendar written in C. Print the current month, any month, or a whole year, with today's date highlighted in your terminal.

## Example

```
$ ccal 10 2026
Su Mo Tu We Th Fr Sa
             1  2  3
 4  5  6  7  8  9 10
11 12 13 14 15 16 17
18 19 20 21 22 23 24
25 26 27 28 29 30 31
```

When you view the current month, today's date is shown in reverse video.

## Usage

```
ccal                  # current month
ccal <month> <year>   # a specific month, e.g. ccal 10 2026
ccal <year>           # every month of a year, e.g. ccal 2026
```

| Argument | Meaning                    |
|----------|----------------------------|
| `month`  | Number from 1 to 12        |
| `year`   | Four-digit year, e.g. 2026 |

An invalid month prints an error and exits with status 1.

## Building

You need a C compiler (GCC or Clang) and `make`.

```bash
git clone https://github.com/YOUR_USERNAME/ccal.git
cd ccal
make
./ccal
```

Other targets:

| Command          | What it does                                               |
|------------------|------------------------------------------------------------|
| `make test`      | Builds and runs a few output checks                        |
| `make debug`     | Builds with AddressSanitizer and UBSan                     |
| `make install`   | Installs to `/usr/local/bin` (override with `PREFIX=...`)  |
| `make uninstall` | Removes the installed binary                               |
| `make clean`     | Deletes build output                                       |

Without `make`, you can compile directly:

```bash
gcc -Wall -Wextra src/calendar.c -o ccal
```

### Debian, Ubuntu, Kali

```bash
sudo apt update && sudo apt install build-essential
```

### Windows

- **WSL:** install with `wsl --install`, then follow the Linux steps above.
- **MSYS2 / MinGW-w64:** `gcc -Wall -Wextra src/calendar.c -o ccal.exe`
- **MSVC:** from a Developer Command Prompt, run `cl /W4 /D_CRT_SECURE_NO_WARNINGS src\calendar.c /Fe:ccal.exe`

Use Windows Terminal or PowerShell 7 so the highlight renders correctly. The legacy `cmd.exe` console may show raw escape codes.

## How it works

The program uses `mktime()` from `<time.h>` to let the C library do the date maths:

- **First weekday:** set the date to the 1st of the month and read `tm_wday` after `mktime()` normalises it.
- **Days in a month:** ask for "day 0" of the following month, which normalises to the last day of the target month. Leap years are handled automatically.

## Known limitations

- Input is parsed with `atoi()`, so non-numeric arguments are read as `0`. Switching to `strtol()` with validation would be a good improvement.
- Weeks always start on Sunday.
- Highlighting uses ANSI escape codes, so output piped to a file will contain them.

## Ideas for contributions

- Option to start the week on Monday
- Side-by-side month layout for full-year output
- Stricter argument validation
- A `--no-color` flag

## License

Released under the [MIT License](LICENSE).
