.386
.model flat, stdcall
.stack 4096

.data
    ; --- Task 1 Data ---
    shield DB 75                    ; Player's initial shield strength

    ; --- Task 2 Data ---
    inventory DB 10, 15, 25, 30, 40 ; Array of 5 item powers

    ; --- Task 3 Data ---
    treasure DW 1000, 2000, 3000    ; Array of WORD values for treasure

.code
main proc
    ; (Note: mov ax, @data and mov ds, ax removed for 32-bit compatibility)

    ; ==========================================
    ; TASK 1: Direct Addressing (Shield Update)
    ; ==========================================
    mov al, shield      
    add al, 30          
    mov shield, al      

    ; ==========================================
    ; TASK 2: Indirect Addressing (Inventory Array)
    ; ==========================================
    mov ecx, 5                 ; Upgraded CX to ECX for 32-bit loop counter
    mov esi, offset inventory  ; Upgraded SI to ESI for 32-bit address

InventoryLoop:
    mov al, [esi]       
    add al, 5           
    mov [esi], al       
    inc esi             ; Move to the next byte
    loop InventoryLoop  

    ; ==========================================
    ; TASK 3: Indirect Addressing (Treasure Total)
    ; ==========================================
    mov ecx, 3                 ; Upgraded CX to ECX
    mov ebx, offset treasure   ; Upgraded BX to EBX
    mov ax, 0                 

TreasureLoop:
    add ax, [ebx]       
    add ebx, 2          ; Increment by 2 because DW is 2 bytes/WORD
    loop TreasureLoop  

    mov dx, ax          

    ; ==========================================
    ; Exit Program
    ; ==========================================
    mov ah, 4ch

main endp
end main