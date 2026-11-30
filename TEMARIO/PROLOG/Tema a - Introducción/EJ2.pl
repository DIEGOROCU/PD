/*
Enunciado: Define suma/3 para relacionar dos sumandos y su suma cuando se
conocen los dos sumandos o el resultado y uno de ellos. Define resta/3 como
la relación inversa correspondiente y comprueba consultas en ambos sentidos.
*/

suma(X, Y, Z) :-
    integer(X),
    integer(Y),
    !,
    Z is X + Y.
suma(X, Y, Z) :-
    integer(Z),
    between(0, Z, X),
    Y is Z - X.

resta(X, Y, Z) :- suma(Y, Z, X).

/*
?- suma(2, 3, S).
S = 5.

?- suma(X, 2, 5).
X = 3.

?- resta(5, 2, R).
R = 3.
*/