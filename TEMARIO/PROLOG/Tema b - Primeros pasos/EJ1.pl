/*
Enunciado: Completa fact/2 para que fact(N,F) exprese que F es el factorial
de N. Prueba a calcular un factorial y observa que el cálculo inverso no
funciona con esta definición basada en is/2.
*/

fact(0, 1).
fact(N, F) :-
    N > 0,
    N1 is N - 1,
    fact(N1, F1),
    F is F1 * N.

/*
?- fact(5, F).
F = 120.

?- fact(N, 120).
ERROR: Arguments are not sufficiently instantiated
*/