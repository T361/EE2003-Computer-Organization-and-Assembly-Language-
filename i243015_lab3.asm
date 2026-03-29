
.386
.model flat,stdcall
.stack 4096

.data
; =========================
; Task 1: Crew Vitals
; =========================
oxygenLevel DB 95
powerUnits  DW 2500

; =========================
; Task 3: System Status Codes (ASCII)
; =========================
alertCode  DB 'A'   ; ASCII 65
normalCode DB 'N'   ; ASCII 78

; =========================
; Task 4: Mission Code
; =========================
missionCode DB "ORBITAL", '$'

.code
main PROC

; =========================
; Task 1: Addressing Modes
; =========================
    mov ax, 75          ; Load test value 75 into AX (Immediate)
    mov bx, ax          ; Copy AX into BX (Register)
    mov cx, powerUnits ; Load actual power units into CX (Memory)

; =========================
; Task 2: Station Operations
; =========================

; Power operations
    add cx, 30     ; Solar panels activated (+30)
    add cx, 15     ; Backup generator engaged (+15)
    sub cx, 1      ; System power drain (-1)
    sub cx, 1      ; Cooling system failure (-1)
    sub cx, 1      ; Navigation system boot (-1)

; Oxygen operations
    mov al, oxygenLevel
    sub al, 15     ; Life support malfunction (-15)
    sub al, 25     ; Meteor impact damage (-25)
    inc al         ; Emergency oxygen boost (+1)
    mov oxygenLevel, al

; =========================
; Task 3: ASCII Codes
; =========================
    mov al, alertCode   ; Load alert code into AL
    mov bl, normalCode  ; Load normal code into BL

; =========================
; Task 4: String Operators
; =========================
    mov ax, TYPE missionCode      ; bytes per character
    mov bx, LENGTHOF missionCode  ; number of characters
    mov cx, SIZEOF missionCode    ; total bytes
    mov edx, OFFSET missionCode    ; memory address

main ENDP
END main
