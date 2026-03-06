section .text
global sort
global get_words
section .data
    ;delimitatorii pt strtok 
    delims db ' ', ',', '.', 10, 0 

section .text
extern strcmp
extern strtok
extern qsort
extern strlen

;Functia compare pt qsort Prima data dupa lungime apoi lexicografic
compare :
    ; create a new stack frame
    enter 0,0
    push ebx
    push esi
    push edi
    ;primul cuv
    mov esi, [ebp + 8]
    ;al doilea cuvant
    mov edi, [ebp + 12]
    ;punem cuvantul efectiv in esi si edi nu pointer
    mov esi, [esi]        
    mov edi, [edi]         
    ;Comparam lungimea prima oara 
    ;push ebx
    push esi     
    call strlen
    mov ebx, eax
    ;curatam stack dupa strlen
    add esp, 4
    ;trimitem si al doilea cuvant
    push edi
    call strlen
    mov edx,eax
    ;curatam
    add esp, 4
    ;iar apoi le comparam dupa lungime
    cmp ebx,edx
    jg greater
    jl lower
    ;mov eax,0
    ;vom compara lexicografic acum cu strcmp
    push edi
    push esi
    call strcmp
    ;eax va fi direct -1 sau 1 sau 0 direct din strcmp :)
    ;mov edx,eax
    pop esi
    pop edi
    jmp end_compare

lower:
    ;-1 daca e mai mic va returna compare pt qsort
    mov eax,-1
    jmp end_compare
greater:
    ;idem doar ca 1 daca primul e mai mare
    mov eax,1
    jmp end_compare

end_compare:
    pop edi
    pop esi
    pop ebx
    leave              
    ret

;; sort(char **words, int number_of_words, int size)
;  functia va trebui sa apeleze qsort pentru soratrea cuvintelor 
;  dupa lungime si apoi lexicografix
sort:
    ; create a new stack frame
    enter 0, 0
    ;salvam valorile pt ca le restituim dupa
    push ebx
    push esi
    push edi
    ;Salvam vect cuv
    mov edi, [ebp + 8]
    ;salvam n_words
    mov esi, [ebp + 12]
    ;salvam size
    mov ebx, [ebp + 16]

    ;Trebuie sa apelam qsort deci ne trebuie o
    ;functie compare , asa ca o trimitem
    push compare   
    ;trimitem int size
    push ebx
    ;trimitem number_of_words
    push esi
    ;trimitem vectorul de cuv
    push edi
    ;in final apelam qsort
    call qsort
    ;la final curatam apelul
    add esp, 16
    pop edi
    pop esi
    pop ebx
    leave
    ret

;; get_words(char *s, char **words, int number_of_words)
;  separa stringul s in cuvinte si salveaza cuvintele in words
;  number_of_words reprezinta numarul de cuvinte
get_words:
    ; create a new stack frame
    enter 0, 0
    push esi
    push edi
    push ebx
    ;punem in esi stringul
    mov esi, [ebp + 8]
    ;in edi punem vect de cuv
    mov edi, [ebp + 12]
    ;iar in edx nr de cuv
    mov edx, [ebp + 16]
    xor ecx, ecx
for:
    ;ecx va fi i pt strtok
    cmp ecx, edx
    jge end_for

    push ecx
    push edx
    ;trimitem la strtok , delimitatorii
    push delims
    ;trimitem la strtok prima data stringul
    ;dar dupa va fi NULL strtok(NULL,delims)
    push esi
    call strtok
    ;curata stackul (edi/esi)
    add esp, 8           

    ; pop la edx si ecx posibil modificate de strtok
    pop edx
    pop ecx
    push edx
    mov edx, ecx
    ;accesam indexul corect din vect de cuvinte
    imul edx, 4
    ;si punem rezultatul strtok
    mov [edi + edx], eax
    pop edx
    inc ecx
    ;NULL pt strtok 
    mov esi, 0

    jmp for

end_for:
    pop ebx
    pop edi
    pop esi
    leave
    ret