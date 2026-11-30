/*
Enunciado: Define elemento/2 y longit/2 para reproducir el funcionamiento de
member/2 y length/2, respectivamente.
*/

elemento(X, [X|_]).
elemento(X, [Y|Xs]) :-
    X \== Y,
    elemento(X, Xs).

longit([], 0).
longit([_|Xs], N) :-
    longit(Xs, N0),
    N is N0 + 1.

/*
?- elemento(1, [1, 2, 1, 3]).
true ;
true ;
false.

?- elemento(X, [a, b]).
X = a ;
X = b ;
false.

?- longit([a, b, c], N).
N = 3.
*/