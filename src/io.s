@ -----------------------------------------------------------------------------
@ io.s - input/output functions for the CT Board calculator
@
@ All functions follow the AAPCS:
@   - arguments in r0..r3, return value in r0
@   - r4..r7 must be saved with push/pop if they are used
@   - return with "bx lr" (or "pop {..., pc}" when lr was pushed)
@ -----------------------------------------------------------------------------

        .syntax unified
        .cpu    cortex-m0       @ assembler rejects anything outside Armv6-M
        .thumb

        .text
        .align  2

@ -----------------------------------------------------------------------------
@ uint32_t read_values(uint32_t address)
@   r0 = address to read from (e.g. the DIP switches at 0x60000200)
@   returns r0 = 32-bit word at that address
@ -----------------------------------------------------------------------------
        .global read_values
        .type   read_values, %function
read_values:
        @ TODO
        movs    r0, #0
        bx      lr
        .size   read_values, . - read_values

@ -----------------------------------------------------------------------------
@ void printResult(uint32_t result)
@   r0 = result to show on the 7-segment display
@ -----------------------------------------------------------------------------
        .global printResult
        .type   printResult, %function
printResult:
        @ TODO
        bx      lr
        .size   printResult, . - printResult

@ -----------------------------------------------------------------------------
@ void printError(void)
@   writes an error message to the LCD (to be implemented later)
@ -----------------------------------------------------------------------------
        .global printError
        .type   printError, %function
printError:
        @ TODO: write error message to the LCD
        bx      lr
        .size   printError, . - printError

        .end
