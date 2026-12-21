; Program: Sum of integers from 1 to 10
; Architecture: 8-bit Mini CPU
; Expected Result: 55 (Decimal)

LOADI R0, 0          ; Initialize sum to 0
LOADI R1, 10         ; Initialize counter to 10

LOOP:
ADD R0, R0, R1       ; Add counter to sum
ADDI R1, 255         ; Decrement counter by 1
JZ END               ; Exit when counter reaches 0
JMP LOOP             ; Repeat loop

END:
HALT                 ; Stop execution

; Final Result:
; R0 = 55 (00110111 in binary)
