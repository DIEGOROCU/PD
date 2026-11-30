/*
Enunciado: Define es_abb/1 para comprobar si su argumento es un árbol binario
de búsqueda construido con ab_vacio/0 y ab/3. Se supone que los datos son
números entre 0 y 100; se permite que el mismo dato aparezca en ambos lados
según las comparaciones <= y >=.
*/

es_abb(ab_vacio).
es_abb(ab(Dato, Izquierdo, Derecho)) :-
    integer(Dato),
    between(0, 100, Dato),
    es_abb(Izquierdo),
    es_abb(Derecho),
    subarbol_izquierdo_valido(Izquierdo, Dato),
    subarbol_derecho_valido(Derecho, Dato).

subarbol_izquierdo_valido(ab_vacio, _).
subarbol_izquierdo_valido(Izquierdo, Dato) :-
    max_nodo_abb(Izquierdo, MaxIzq),
    MaxIzq =< Dato.

subarbol_derecho_valido(ab_vacio, _).
subarbol_derecho_valido(Derecho, Dato) :-
    min_nodo_abb(Derecho, MinDer),
    MinDer >= Dato.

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
La comprobación de máximos y mínimos de los subárboles implementa las
condiciones de búsqueda, pero puede volver a recorrerlos varias veces.

?- es_abb(ab(2, ab(1, ab_vacio, ab_vacio), ab(3, ab_vacio, ab_vacio))).
true.

?- es_abb(ab(2, ab(3, ab_vacio, ab_vacio), ab_vacio)).
false.
*/