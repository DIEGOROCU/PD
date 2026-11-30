/*
Enunciado: Define es_ab_nat/1 para comprobar que el argumento es un árbol
binario construido con ab_vacio/0 y ab/3 y que todos sus datos son números
enteros no negativos.
*/

es_ab_nat(ab_vacio).
es_ab_nat(ab(Dato, Izquierdo, Derecho)) :-
    integer(Dato),
    Dato >= 0,
    es_ab_nat(Izquierdo),
    es_ab_nat(Derecho).

/*
?- es_ab_nat(ab(3, ab_vacio, ab(0, ab_vacio, ab_vacio))).
true.

?- es_ab_nat(ab(-1, ab_vacio, ab_vacio)).
false.

?- es_ab_nat(ab(2, ab_vacio, nodo)).
false.
*/
