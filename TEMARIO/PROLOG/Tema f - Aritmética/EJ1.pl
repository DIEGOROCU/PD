/*
Enunciado: Define potencia(X,N,P) para que P sea X elevado a N, donde N es
un entero no negativo. No uses operadores predefinidos de potenciación.
*/

potencia(X, 0, 1) :-
    number(X).
potencia(X, N, P) :-
    number(X),
    integer(N),
    N > 0,
    N1 is N - 1,
    potencia(X, N1, P1),
    P is X * P1.

/*
?- potencia(2, 5, P).
P = 32.

?- potencia(3, 0, P).
P = 1.
*/