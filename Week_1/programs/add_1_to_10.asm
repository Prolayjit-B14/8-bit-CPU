; Program: Sum of integers from 1 to 10 (result: 55 = 0x37)
; Registers: R0 = running sum, R1 = loop counter
; Note: ADDI R1, 255 adds 0xFF (-1 in 8-bit two's complement) mod 256
;       and updates the Zero Flag (Z), which JZ tests for loop exit.

        LOADI R0, 0         ; 0x00 | 0000 00 00000000 00 | 0x0000
        LOADI R1, 10        ; 0x01 | 0000 01 00001010 00 | 0x0428

LOOP:
        ADD   R0, R0, R1    ; 0x02 | 0100 00 00 01 000000 | 0x4040
        ADDI  R1, 255       ; 0x03 | 0101 01 11111111 00 | 0x57FC
        JZ    END           ; 0x04 | 1010 00000110 0000   | 0xA060
        JMP   LOOP          ; 0x05 | 1001 00000010 0000   | 0x9020

END:
        HALT                ; 0x06 | 1011 00000000 0000   | 0xB000
