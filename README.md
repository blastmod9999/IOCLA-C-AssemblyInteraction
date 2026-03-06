#Nica Antonio Ionut 313CA



# ---------------------------------------Tema 3 PCLP2-----------------------------------




# ------------------------- Task 1 -----------------------------

In acest task , primim o lista simplu inlantuita cu n numere
care are setate pointerele *next NULL
Mod implementare : "Doua for uri " unul dupa i unul dupa j in cazul nostru
ecx si eax in care facem urmatoarea chestie :
    - punem in ebx structura
    - primul for merge din 8 in 8 adica exact din valoare in valoare
    - al doilea for merge exact la fel din valoare in valoare
cum se face linkuirea :
prima data avem un nod(i) dupa care in al doilea for
extragem toate nodurile in alt nod , nod(j) , si le testam in felul urmator
daca nod(i).val++ == nod(j) => nod(i).next = nod(j) am scris in comentarii fiecare pas
dupa iesirea din al 2 lea for verificam daca nodul(i).val este 1 adica head-ul nostru
si daca este il salvam , daca nu sarim peste (skip si trecem la urmatarea linkuire)
Aceasta metoda merge deoarece stim sigur ca toate valorile sunt consecutive.
dupa care la final punem in eax edi adica head ul (eax este intors de functia noastra)


# ------------------------- Task 2 -----------------------------

Task 2 reprezinta o implementare de strtok si o functie de compare specifica qsort
Prima oara extragem cuvintele cu strtok , clasic iar apoi cand se va apela sort , 
noi trebuie sa trimitem toti parametrii incluzand functia de comparatie cate qsort din c

1.get_words:
Se salveaza parametrii in esi , edi , edx si se reseteaza indexul de la for
incepem loop-ul si salvam ecx si edx in stiva (parametrii posibili modificati de strtok)
estentiali pt noi. trimitem la strtok delimitatorii si stringul(prima data este exact stringul)
a doua oara va fi NULL sau 0 dupa apelare se curata stack ul add esp,8 (2 x 4)
accesam indexul unde vrem sa salvam eexact cuvantul separat si il adaugam in vect de cuvinte
incrementam indexul si facem stringul NULL pt strtok mov esi,0

2.sort 
Se salveaza in esi edi ebx parametrii pe care ii vom trimite la qsort impreuna cu functia compare

compare : se foloseste de alte 2 fc ajutatoare pt cazurile clasice respectiv len > / len < astfel intoarcem 1/-1
in eax in functie de care dintre cele 2 cuvinte este mai lung
daca acestea sunt egale se trece la sortare lexicografica , trimitem esi si edi , primul si al doilea cuvant la strcmp 
dupa care efectiv mergem la end_compare pt ca ultima val a lui eax va fi fix rez din str cmp -1/0/1 astfel functia este completa


# ------------------------- Task 3 -----------------------------

Avem de calculat recursiv al n-elea termen din sirul lui fibo. generalizat cu k fixat de noi
kfib: este functia principala , este apelata din c si ni se trimit in ebp + 8 respectiv ebp+12
n si k pe care le vom utiliza , salvam valoarea n ului de la inceput pt siguranta
facem compararile pt cazurile generale , n<k respectiv n = k pt care returnam direct ceea ce ne trebuie
0 sau 1 daca nu e caz general , resetam indexul pt recursivitate , si suma sirului dupa care intram in rec
in recursivitate verificam mereu ca ecx < esi (i<k) conditie de iesire dupa care incarcam in stiva suma si indexul
iar apoi apelam recursiv kfib din nou cu valorile actualizate kfib (n-i,k) aici folosim ebx ul. dupa care la intoarcere din
recursivitate le scoatem si adaugam la suma generala calculul kfib salvat in eax si trecem la urmatorul ecx i++
se repeta pana cand se ajunge la k adica am terminat suma termenilor pana la n curent si mutam in eax , edx suma.

