/*
Enunciado: Define aplanar/2 para aplanar una lista de listas. Por ejemplo,
aplanar([[1,2],[3],[4,5]], [1,2,3,4,5]) debe ser cierto.
*/

aplanar([], []).
aplanar([Lista|Listas], Aplanada) :-
    aplanar(Listas, Resto),
    append(Lista, Resto, Aplanada).

/*
?- aplanar([[1, 2], [3], [4, 5]], L).
L = [1, 2, 3, 4, 5].
*/