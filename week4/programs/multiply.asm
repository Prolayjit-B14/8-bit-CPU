; multiply.asm — Compute 6 * 7 = 42 (0x2A) by repeated addition
        LOADI R0, 0         ; R0 = accumulator (0)
        LOADI R1, 6         ; R1 = multiplicand (6)
        LOADI R2, 7         ; R2 = loop counter (7)
LOOP:   ADD   R0, R0, R1    ; R0 = R0 + R1
        ADDI  R2, 255       ; R2 = R2 - 1 (mod 256), updates Z
        JZ    DONE          ; if R2 == 0, exit
        JMP   LOOP          ; repeat
DONE:   STORE R0, 16        ; DMEM[0x10] = 42 (0x2A)
        HALT                ; stop with R0 = 42 (0x2A)
