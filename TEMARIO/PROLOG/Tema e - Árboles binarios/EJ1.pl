/*
Enunciado: Define un predicado que recorra un árbol binario en inorden y
devuelva en una lista los datos visitados. Los árboles usan ab_vacio/0 y
ab/3.
*/

inorden(ab_vacio, []).
inorden(ab(Dato, Izquierdo, Derecho), Datos) :-
    inorden(Izquierdo, DatosIzq),
    inorden(Derecho, DatosDer),
    append(DatosIzq, [Dato|DatosDer], Datos).

/*
?- inorden(ab(2, ab(1, ab_vacio, ab_vacio), ab(3, ab_vacio, ab_vacio)), L).
L = [1, 2, 3].
*/