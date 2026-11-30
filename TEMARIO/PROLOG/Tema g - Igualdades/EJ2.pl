/*
Enunciado: Define cuenta/3 para contar las apariciones idénticas de X en L,
usando == y \==. Define cuenta_unif/3 de manera análoga con = y \=. Compara
cuenta(a, [a, B, a], N) con cuenta_unif(a, [a, B, a], N).
*/

cuenta(_, [], 0).
cuenta(X, [Y|Ys], N) :-
    X == Y, !,
    cuenta(X, Ys, N0),
    N is N0 + 1.
cuenta(X, [Y|Ys], N) :-
    X \== Y,
    cuenta(X, Ys, N).

cuenta_unif(_, [], 0).
cuenta_unif(X, [Y|Ys], N) :-
    X = Y, !,
    cuenta_unif(X, Ys, N0),
    N is N0 + 1.
cuenta_unif(X, [Y|Ys], N) :-
    X \= Y,
    cuenta_unif(X, Ys, N).

/*
?- cuenta(a, [a, B, a], N).
N = 2.

?- cuenta_unif(a, [a, B, a], N).
B = a,
N = 3.

==/2 no instancia B, por lo que solo cuenta las dos apariciones ya idénticas
a. La unificación hace que B = a y por ello cuenta tres apariciones.
*/
