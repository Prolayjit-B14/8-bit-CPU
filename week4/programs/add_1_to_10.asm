; add_1_to_10.asm — Sum integers from 1 to 10 = 55 (0x37)
        LOADI R0, 0         ; R0 = accumulator (0)
        LOADI R1, 10        ; R1 = loop counter (10)
LOOP:   ADD   R0, R0, R1    ; R0 = R0 + R1
        ADDI  R1, 255       ; R1 = (R1 + 255) mod 256 (-1), updates Z
        JZ    END           ; if Z == 1, exit loop
        JMP   LOOP          ; repeat loop
END:    HALT                ; stop with R0 = 55 (0x37)
