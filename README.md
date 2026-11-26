# ct-board-calculator

A calculator for the [InES CT Board](https://ennis.zhaw.ch/wiki/doku.php?id=start), written in C and Thumb assembly for Armv6-M.

It's purely an exercise in assembly and C, and serves no further purpose.


### Requirements

**Hardware**

- InES CT Board (STM32F429)
- USB cable to connect the board to your computer

**Software**

| Tool | Purpose |
|---|---|
| [Arm GNU Toolchain](https://developer.arm.com/downloads/-/arm-gnu-toolchain-downloads) (`arm-none-eabi-gcc`) | Compiler, assembler and linker |
| `make` | Build system |
| [OpenOCD](https://openocd.org/) or [stlink](https://github.com/stlink-org/stlink) (`st-flash`) | Flashing and debugging the board |
| `libctboard` (from the CT course material) | Register definitions and helpers for the CT Board |


## Licence

Do with this code what you want.
