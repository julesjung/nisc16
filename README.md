# NISC-16

[![GitHub License](https://img.shields.io/github/license/julesjung/nisc16)](https://github.com/julesjung/nisc16/blob/main/LICENSE.txt)
[![GitHub Release](https://img.shields.io/github/v/release/julesjung/nisc16?include_prereleases)](https://github.com/julesjung/nisc16/releases)

NISC-16 is a custom **16-bit RISC CPU architecture** featuring a Rust-based assembler via [customasm](https://github.com/hlorenzi/customasm).
It implements arithmetic, logic, branching, and memory instructions, with 8 general-purpose registers (r0-r7).
This project provides a simple platform for experimenting with ISA design and emulator development.

## Features

- **Registers**: 8 16-bit general-purpose registers (r0 fixed to zero, r7 as stack pointer)
- **ALU operations**: `ADD`, `ADC`, `SUB`, `SBB`, `AND`, `OR`, `XOR`, `NOT`, shifts, rotates
- **Flags**: `CARRY`, `OVERFLOW`, `ZERO`, `SIGNED`
- **Control flow**: conditional branches and jumps with signed offsets
- **Memory access**: 8-bit and 16-bit load/store instructions

## Installation

### From Cargo

Make sure that you have Rust installed on your system. Then, run:

```sh
cargo install nisc16 --git https://github.com/julesjung/nisc16.git
```

## Example

Some program examples can be found in the `examples/` directory.

## Usage

To see all available commands:

```sh
nisc16 help
```

## License

Licensed under the [GPLv3](https://github.com/julesjung/risc16/blob/main/LICENSE.txt).
