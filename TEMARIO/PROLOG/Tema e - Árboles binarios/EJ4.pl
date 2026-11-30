/*
Enunciado: Mejora la solución de es_abb/1 para no calcular repetidamente
máximos y mínimos. Define un predicado que compruebe en una sola pasada que
cada dato del árbol pertenece al intervalo permitido por sus antecesores.
Se supone que los datos son números entre 0 y 100.
*/

es_abb_eficiente(Arbol) :-
    abb_en_rango(Arbol, 0, 100).

abb_en_rango(ab_vacio, _, _).
abb_en_rango(ab(Dato, Izquierdo, Derecho), Minimo, Maximo) :-
    integer(Dato),
    Dato >= Minimo,
    Dato =< Maximo,
    abb_en_rango(Izquierdo, Minimo, Dato),
    abb_en_rango(Derecho, Dato, Maximo).

/*
El subárbol izquierdo recibe el límite superior del dato actual, mientras
que el derecho recibe ese dato como límite inferior. Así cada nodo se
comprueba una sola vez.

?- es_abb_eficiente(ab(2, ab(1, ab_vacio, ab_vacio), ab(3, ab_vacio, ab_vacio))).
true.

?- es_abb_eficiente(ab(2, ab(3, ab_vacio, ab_vacio), ab_vacio)).
false.
*/