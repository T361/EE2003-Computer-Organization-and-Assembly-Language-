.386

.model flat, stdcall

.stack 4096


.data

    ; Q4: Character

    charA db 'A'


    ; Q5: String

    str1 db "ASSEMBLY"


    ; Memory storage for Q1/Q2

    val1 dw 15       ; example value for AX/CX

    val2 dw 10       ; example value for BX/DX


    result1 dw ?     ; store results for Q1/Q2

    result2 dw ?     


.code

main PROC


    ; ===============================

    ; Q1: Addition and Subtraction with registers

    ; Add: AX/CX   Subtract: BX/DX

    ; ===============================


    mov ax, val1     ; AX = 15

    mov bx, val2     ; BX = 10


    add ax, bx       ; AX = 15 + 10 = 25

    sub ax, bx       ; AX = 25 - 10 = 15

    mov result1, ax  ; store result


    ; Try 8-bit registers

    mov al, 5        ; AL = 5

    mov bl, 3        ; BL = 3

    add al, bl       ; AL = 5 + 3 = 8

    sub al, bl       ; AL = 8 - 3 = 5


    mov ah, 2        ; AH = 2

    mov bh, 1        ; BH = 1

    add ah, bh       ; AH = 2 + 1 = 3

    sub ah, bh       ; AH = 3 - 1 = 2


    mov cl, 7        ; CL = 7

    mov dl, 4        ; DL = 4

    add cl, dl       ; CL = 7 + 4 = 11

    sub cl, dl       ; CL = 11 - 4 = 7


    mov ch, 8        ; CH = 8

    mov dh, 5        ; DH = 5

    add ch, dh       ; CH = 8 + 5 = 13

    sub ch, dh       ; CH = 13 - 5 = 8


    ; ===============================

    ; Q2: Add/Subtract based on roll number even/odd

    ; Roll = 3015 -> even -> add/subtract by 8

    ; Add: AX/CX   Subtract: BX/DX

    ; ===============================


    mov ax, 10       ; AX = 10

    mov bx, 4        ; BX = 4

    add ax, 8        ; AX = 10 + 8 = 18

    sub bx, 8        ; BX = 4 - 8 = -4 (two's complement = 0xFFFC)

    mov result2, ax


    mov al, 2        ; AL = 2

    mov bl, 3        ; BL = 3

    add al, 8        ; AL = 2 + 8 = 10

    sub bl, 8        ; BL = 3 - 8 = -5 (0xFB)


    ; ===============================

    ; Q3: Add binary and hex numbers in registers

    ; Example: AX = binary 1010b = 0Ah, BX = hex 0Fh

    ; ===============================


    mov ax, 1010b    ; AX = 1010 binary = 10 decimal

    mov bx, 0Fh      ; BX = 0x0F = 15 decimal

    add ax, bx       ; AX = 10 + 15 = 25 decimal


    ; ===============================

    ; Q4: Character 'A' -> AL -> next character

    ; ===============================


    mov al, charA     ; AL = 'A' (ASCII 65)

    inc al            ; AL = 66 ('B')


    ; ===============================

    ; Q5: String "ASSEMBLY" and TYPE/LENGTHOF/SIZEOF

    ; ===============================


    mov ax, TYPE str1        ; AX = size of 1 element (1 byte)

    mov bx, LENGTHOF str1    ; BX = number of elements = 8

    mov cx, SIZEOF str1      ; CX = TYPE * LENGTH = 1 * 8 = 8


main ENDP

END main