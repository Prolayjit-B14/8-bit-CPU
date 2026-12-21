; 8-bit Mini CPU - Sum of numbers 1 to 10
; R0 = running sum, R1 = counter (10..0), R2 = constant 1
; Expected final result: dmem[0x10] = 0x37 (55 decimal)

0x00: MOVI R0, #0        ; 1000
0x01: MOVI R1, #10       ; 140A
0x02: MOVI R2, #1        ; 1801
0x03: ADD  R0, R1        ; 2100  (loop start)
0x04: SUB  R1, R2        ; 3600  (updates Z flag)
0x05: JZ   0x07          ; 9007  (exit if R1 == 0)
0x06: JMP  0x03          ; 8003  (repeat)
0x07: STORE R0, [0x10]   ; 7010  (dmem[0x10] = 0x37)
0x08: HALT               ; F000
