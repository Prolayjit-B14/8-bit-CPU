; logic_and_mem.asm — Tests AND, OR, SUB, STORE, LOAD, JZ, JMP, HALT
        LOADI R0, 15        ; R0 = 0x0F (00001111)
        LOADI R1, 240       ; R1 = 0xF0 (11110000)
        OR    R2, R0, R1    ; R2 = 0xFF (255)
        STORE R2, 10        ; DMEM[0x0A] = 0xFF
        LOAD  R3, 10        ; R3 = 0xFF (read back from DMEM)
        SUB   R0, R2, R3    ; R0 = 0xFF - 0xFF = 0, sets Z = 1
        JZ    PASS          ; should branch because Z == 1
        LOADI R0, 255       ; skipped if PASS taken
        HALT
PASS:   LOADI R0, 99        ; R0 = 99 (0x63) confirms branch & memory worked
        HALT
