/*
Enunciado: Define es_ab_equil/1 para comprobar que un árbol binario está
equilibrado: la diferencia de profundidad de sus subárboles es como máximo
1 y ambos también están equilibrados. Calcula la profundidad en el mismo
recorrido mediante es_ab_equil_prof/2.
*/

es_ab_equil(Arbol) :-
    es_ab_equil_prof(Arbol, _).

es_ab_equil_prof(ab_vacio, 0).
es_ab_equil_prof(ab(_, Izquierdo, Derecho), Profundidad) :-
    es_ab_equil_prof(Izquierdo, ProfIzq),
    es_ab_equil_prof(Derecho, ProfDer),
    Diferencia is abs(ProfIzq - ProfDer),
    Diferencia =< 1,
    Profundidad is max(ProfIzq, ProfDer) + 1.

/*
?- es_ab_equil_prof(ab(1, ab_vacio, ab(2, ab_vacio, ab_vacio)), P).
P = 2.

?- es_ab_equil(ab(1, ab_vacio, ab(2, ab_vacio, ab(3, ab_vacio, ab_vacio)))).
false.
*/