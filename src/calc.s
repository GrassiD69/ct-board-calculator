@ -----------------------------------------------------------------------------
@ calc.s - arithmetic functions for the CT Board calculator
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
@ uint32_t add(uint32_t first_operand, uint32_t second_operand)
@   r0 = first_operand, r1 = second_operand
@   returns r0 = first_operand + second_operand
@ -----------------------------------------------------------------------------
        .global add
        .type   add, %function
add:
        @ TODO
        movs    r0, #0
        bx      lr
        .size   add, . - add

@ -----------------------------------------------------------------------------
@ uint32_t subtract(uint32_t first_operand, uint32_t second_operand)
@   r0 = first_operand, r1 = second_operand
@   returns r0 = first_operand - second_operand
@ -----------------------------------------------------------------------------
        .global subtract
        .type   subtract, %function
subtract:
        @ TODO
        movs    r0, #0
        bx      lr
        .size   subtract, . - subtract

@ -----------------------------------------------------------------------------
@ uint32_t multiply(uint32_t first_operand, uint32_t second_operand)
@   r0 = first_operand, r1 = second_operand
@   returns r0 = first_operand * second_operand
@   own shift-and-add implementation, no "muls" (see lab 09)
@ -----------------------------------------------------------------------------
        .global multiply
        .type   multiply, %function
multiply:
        @ TODO
        movs    r0, #0
        bx      lr
        .size   multiply, . - multiply

@ -----------------------------------------------------------------------------
@ uint32_t divide(uint32_t first_operand, uint32_t second_operand)
@   r0 = first_operand (dividend), r1 = second_operand (divisor)
@   returns r0 = first_operand / second_operand
@   own shift-and-subtract implementation (Armv6-M has no divide instruction)
@ -----------------------------------------------------------------------------
        .global divide
        .type   divide, %function
divide:
        @ TODO
        movs    r0, #0
        bx      lr
        .size   divide, . - divide

        .end
