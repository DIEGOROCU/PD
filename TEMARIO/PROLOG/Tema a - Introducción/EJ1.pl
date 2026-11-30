/*
Enunciado: Define qsort/2 y particion/4 para ordenar una lista de números
de menor a mayor mediante quicksort. Comprueba el resultado con la lista
indicada.
*/

qsort([], []).
qsort([P|Xs], Ordenada) :-
    particion(P, Xs, Menores, Mayores),
    qsort(Menores, OrdMenores),
    qsort(Mayores, OrdMayores),
    append(OrdMenores, [P|OrdMayores], Ordenada).

particion(_, [], [], []).
particion(P, [X|Xs], [X|Ms], Gs) :-
    X =< P, !,
    particion(P, Xs, Ms, Gs).
particion(P, [X|Xs], Ms, [X|Gs]) :-
    particion(P, Xs, Ms, Gs).

/*
?- qsort([3, 1, 4, 1, 5, 9, 2, 6], L).
L = [1, 1, 2, 3, 4, 5, 6, 9].
*/
