global sort

;   struct node {
;    int val;
;    struct node* next;
;   };

;; struct node* sort(int n, struct node* node);
;   The function will link the nodes in the array
;   in ascending order and will return the address
;   of the new found head of the list
; @params:
;   n -> the number of nodes in the array
;   node -> a pointer to the beginning in the array
;   @returns:
;   the address of the head of the sorted list
sort:
    ; create a new stack frame
    enter 0, 0                  
    push ebx                    
    push esi                    
    push edi                       

    ;in ebx pointer catre structura
    mov ebx, [ebp + 12]         
    xor ecx, ecx               

for_1:
    ;comparam cu n for (int i = 0; i<n;i++)
    cmp ecx, [ebp + 8]          
    jge end_for_1               
    mov esi, ecx   
    ;mergem la nodul corespunzator
    ;in functie de ecx stim ca sunt la dist de 8 4+4             
    imul esi, 8                 
    add esi, ebx                               
    ;resetam contorul eax , j
    xor eax, eax                

for_2:
    ;comparam contorul cu n
    cmp eax, [ebp+8]            
    jge end_for_2                  
    push edx                    
    mov edx, eax
    ;inmultim cu 8 si adaugam la edx               
    imul edx, 8                 
    add edx, ebx                
    push eax
    ;punem in eax valoarea efectiva
    ;si o incrementam cu 1                    
    mov eax, [esi]              
    inc eax                     
    ;daca valoarea din eax este exact val(i)+1
    ;adaugam la next adresa lui val(j)
    cmp [edx], eax              
    jne skip
    ;adaugam la next adresa lui val(j)             
    mov [esi+4], edx            
skip:
    pop eax                    
    pop edx                                       
    ;trecem la urm j
    inc eax                     
    jmp for_2

end_for_2:
    mov eax, [esi]
    ;dupa fiecare for interior , verificam daca am gasit head
    ;head => val(i)=1             
    cmp eax, 1
    jne save_head_fail 
    mov edi, esi                
save_head_fail:
    ;trecem la urm index
    inc ecx                     
    jmp for_1

end_for_1:
    ;dupa ce am terminat , punem in eax head ul
    mov eax, edi                
    pop edi                     
    pop esi                     
    pop ebx                     
    leave                       
ret

