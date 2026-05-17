# Roman Numeral Converter (x86-64 NASM)

A simple x86-64 assembly program that converts Roman numerals passed through command-line arguments into decimal integers.

---

## Overview

This project is written in **NASM assembly** using the **CPsub64** support library/macros.

The program:

- Reads Roman numerals from command-line arguments
- Converts each numeral into its decimal value
- Prints the original Roman numeral alongside its integer equivalent

Example:

```bash
./roman XIV IX MCMXCIV
```

Output:

```text
XIV = 14
IX = 9
MCMXCIV = 1994
```

---

## Features

- Supports standard Roman numeral symbols:
  - `I = 1`
  - `V = 5`
  - `X = 10`
  - `L = 50`
  - `C = 100`
  - `D = 500`
  - `M = 1000`

- Handles subtractive notation:
  - `IV = 4`
  - `IX = 9`
  - `XL = 40`
  - `XC = 90`
  - `CD = 400`
  - `CM = 900`

- Processes multiple command-line arguments

---

## File Structure

```text
.
├── main.asm
├── CPsub64.inc
├── Macros_CPsub64.inc
└── README.md
```

---

## Requirements

- NASM assembler
- Linux x86-64 environment
- CPsub64 library/includes

Install NASM on Ubuntu/Debian:

```bash
sudo apt install nasm
```

---

## Building

Assemble and link the program:

```bash
nasm -f elf64 main.asm -o main.o
ld main.o -o roman
```

If your environment requires linking with additional CPsub64 object files/libraries, include them during linking.

---

## Running

Run the executable followed by Roman numerals:

```bash
./roman X IV MMXXV
```

Example output:

```text
X = 10
IV = 4
MMXXV = 2025
```

---

## How It Works

### Conversion Logic

The program reads each Roman numeral character one at a time and:

1. Converts the current Roman symbol into its decimal value
2. Looks ahead to the next symbol
3. Applies:
   - Addition if current ≥ next
   - Subtraction if current < next

Example:

```text
IV
I = 1
V = 5

Since 1 < 5:
5 - 1 = 4
```

---

## Registers Used

| Register | Purpose |
|----------|----------|
| `r15` | Argument count |
| `r14` | Current argument index |
| `r12` | Print loop index |
| `rsi` | Pointer to current string |
| `rax` | Current Roman numeral value |
| `rbx` | Accumulated decimal result |

---

## Notes

- Input is expected to be valid Roman numerals.
- Lowercase Roman numerals are not currently supported.
- Invalid characters are not explicitly handled.

---

## Future Improvements

- Add lowercase support
- Validate Roman numeral syntax
- Improve error handling
- Refactor control flow for readability
- Add comments for learning purposes

---

## License

This project is open source and available under the MIT License.
