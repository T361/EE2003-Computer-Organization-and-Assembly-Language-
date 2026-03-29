.386
.model flat, stdcall
.stack 4096

.data
; -------- Task 1 Data --------
myHealth      DB 120
enemyHealth1  DB 95

; -------- Task 2 Data --------
enemyHealth2  DW 100
attackCount   DW 7

.code
main PROC

; TASK 1 

    mov cl, myHealth
    mov dl, enemyHealth1

    cmp cl, dl
    ja VictoryAdvantage
    jb DangerZone

VictoryAdvantage:
    mov ax, 1
    jmp CalculateDiff

DangerZone:
    mov ax, 2

CalculateDiff:
    movzx bx, cl
    movzx dx, dl
    sub bx, dx      

 ; TASK 2 

    mov ax, enemyHealth2  
    mov cx, attackCount   

AttackLoop:
    sub ax, 8
    loop AttackLoop

    mov bx, ax            

    cmp ax, 0
    jle EnemyDefeated
    jmp EndProgram

EnemyDefeated:
    mov dx, 1              

EndProgram:
 

main ENDP
END main