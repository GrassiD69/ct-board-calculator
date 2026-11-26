@ -----------------------------------------------------------------------------
@ calc.s - arithmetic functions
@
@ All functions follow the AAPCS:
@   - arguments in r0..r3, return value in r0
@   - r4..r7 must be saved with push/pop if they are used
@   - return with "bx lr" (or "pop {..., pc}" when lr was pushed)
@ -----------------------------------------------------------------------------
        .syntax unified
        .arch   armv6-m
        .cpu    cortex-m0
        .thumb

        .text
        .align  2

//exports
        .global add
        .global subtract
        .global multiply
        .global divide

//functions
        .type   add, %function
add:
        adds    r0, r1
        bx      lr

        .type   subtract, %function
subtract:
        subs    r0, r1
        bx      lr


        .type   multiply, %function
multiply:
        movs    r2, #0
        movs    r3, #16

.Lmul_loop:
        
        lsrs    r0, #1
        bcc     .Lno_add
        adds    r2, r1 
.Lno_add:

.Lshift_multiplicant:
        lsls    r1, #1
        subs    r3, #1

        bne     .Lmul_loop


.Lmul_loop_done:
        movs    r0, r2
        bx lr
        

        .type   divide, %function
divide:
        push    {r4}   
        movs    r2, #0   
        movs    r3, #0    
        movs    r4, #32 

.Ldiv_loop:
        lsls    r2, #1
        lsls    r0, #1
        adcs    r3, r3
        bcs     .Ldiv_subtract
        cmp     r3, r1
        blo     .Ldiv_next

.Ldiv_subtract:
        subs    r3, r1
        adds    r2, #1

.Ldiv_next:
        subs    r4, #1
        bne     .Ldiv_loop

        movs    r0, r2
        pop     {r4}
        bx      lr

        .end
