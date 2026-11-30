/*
Enunciado: Define manhattan/3, que recibe dos puntos punto(X,Y) y un número,
y se cumple cuando el número es la distancia Manhattan entre los puntos:
la suma de las distancias vertical y horizontal.
*/

manhattan(punto(X1, Y1), punto(X2, Y2), Distancia) :-
    number(X1),
    number(Y1),
    number(X2),
    number(Y2),
    Distancia is abs(X1 - X2) + abs(Y1 - Y2).

/*
?- manhattan(punto(1, 2), punto(4, 6), D).
D = 7.
*/
