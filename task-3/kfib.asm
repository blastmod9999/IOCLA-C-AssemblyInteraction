extern printf

section .text
global kfib


kfib:
    ; create a new stack frame
    enter 0, 0
    push ebx
    ;Accesam n in eax
    mov eax , [ebp + 8]
    ;accesam k in esi
    mov esi , [ebp + 12]
    ;vom salva in ebx eax pt memorare in rec
    mov ebx,eax
    cmp eax,esi
    ;cazurile generale 
    jl n_mai_mic_k
    je n_egal_k

    ;Resetam indexul si suma pt
    ;intrarea in recursivitate
    xor edx,edx
    ;i ul pleaca de la 1 (n-i)
    mov ecx,1

    jg rec_kfib

rec_kfib : 
    ;se verifca sa nu fim mai mari decat k cu i
    cmp ecx , esi
    jg end_rec

    ;incarcam indexul si suma de pana acum in stiva
    push ecx
    push edx
    ;facem calculul (n-i) i<k
    mov eax, ebx
    sub eax,ecx
    push esi
    push eax
    ;si trimitem noul n si k in kfib recursiv
    call kfib
    ;curatam stack
    add esp,8
    ;readucem suma precedenta si indexul
    pop edx
    pop ecx
    ;adaugam la suma urm calcul 
    add edx , eax
    ;trecem la urm i < k
    inc ecx
    jmp rec_kfib

n_mai_mic_k : 
    ;caz defaul intoarcem 0 pt n<k
    mov eax,0
    jmp end_kfib


n_egal_k:
    ;intoarcem 1 caz n = k
    mov eax,1
    jmp end_kfib
end_rec:
    ;gata recursivitatea incarcam suma
    ;adica al n-elea termen in eax (ceea ce returneaza functia)
    mov eax,edx
    jmp end_kfib
end_kfib:    
    pop ebx
    ;pop ebp
    ;pop ebx
    leave
    ret

