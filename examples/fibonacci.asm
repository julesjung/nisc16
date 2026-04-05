; This program calculates the nth Fibonacci number.
;
; Registers usage:
; - r1: F(n)
; - r2: F(n+1)
; - r3: F(n+2)
; - r4: n

#bank code

    MOVL r1, 0      ; r1 = F(0)
    MOVL r2, 1      ; r2 = F(1)
    MOVL r4, 24     ; r4 = 24 (25th term)

loop:
    CMP r4, r0
    BEQ end
    ADD r3, r1, r2
    MOV r1, r2
    MOV r2, r3
    DEC r4
    JMP loop

end:
    HLT
