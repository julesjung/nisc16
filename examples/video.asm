#bank code

; r1 = [mem]
; r2 = x
; r3 = y

    MOVL r7, 0
screen:
    MOVH r1, 0x80
    MOVL r3, 0
    INC r7

row:
    CMPL r3, 144
    BEQ screen
    MOVL r2, 0
    INC r3

pixel:
    MOV r4, r2
    ADD r4, r4, r7
    SHR r4, r4, 1
    AND r4, 0b111
    SHL r4, r4, 5

    MOV r5, r3
    ADD r5, r5, r7
    SHR r5, r5, 1
    AND r5, 0b111
    SHL r5, r5, 2

    ADD r4, r4, r5

    MOV r6, r0
    ADD r6, r2, r3
    ADD r6, r6, r7
    ADD r6, r6, r7
    SHR r6, r6, 3
    AND r6, 0b11

    ADD r4, r4, r6

    STL r4, [r1]
    INC r2
    INC r1

    CMPL r2, 180
    BEQ row

    JMP pixel
