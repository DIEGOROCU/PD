/*
Enunciado: Define max_nodo_abb/2 y min_nodo_abb/2 para obtener el mayor y el
menor dato de un árbol binario de búsqueda. Se supone que sus datos están
entre 0 y 100; no se define un máximo ni un mínimo para el árbol vacío.
*/

max_nodo_abb(ab(Dato, ab_vacio, ab_vacio), Dato).
max_nodo_abb(ab(Dato, Izquierdo, ab_vacio), Maximo) :-
    max_nodo_abb(Izquierdo, MaxIzq),
    Maximo is max(Dato, MaxIzq).
max_nodo_abb(ab(Dato, ab_vacio, Derecho), Maximo) :-
    max_nodo_abb(Derecho, MaxDer),
    Maximo is max(Dato, MaxDer).
max_nodo_abb(ab(Dato, Izquierdo, Derecho), Maximo) :-
    Izquierdo \= ab_vacio,
    Derecho \= ab_vacio,
    max_nodo_abb(Izquierdo, MaxIzq),
    max_nodo_abb(Derecho, MaxDer),
    Maximo is max(Dato, max(MaxIzq, MaxDer)).

min_nodo_abb(ab(Dato, ab_vacio, ab_vacio), Dato).
min_nodo_abb(ab(Dato, Izquierdo, ab_vacio), Minimo) :-
    min_nodo_abb(Izquierdo, MinIzq),
    Minimo is min(Dato, MinIzq).
min_nodo_abb(ab(Dato, ab_vacio, Derecho), Minimo) :-
    min_nodo_abb(Derecho, MinDer),
    Minimo is min(Dato, MinDer).
min_nodo_abb(ab(Dato, Izquierdo, Derecho), Minimo) :-
    Izquierdo \= ab_vacio,
    Derecho \= ab_vacio,
    min_nodo_abb(Izquierdo, MinIzq),
    min_nodo_abb(Derecho, MinDer),
    Minimo is min(Dato, min(MinIzq, MinDer)).

/*
?- max_nodo_abb(ab(1, ab_vacio, ab(2, ab_vacio, ab_vacio)), M).
M = 2.

?- min_nodo_abb(ab(1, ab_vacio, ab(2, ab_vacio, ab_vacio)), M).
M = 1.
*/