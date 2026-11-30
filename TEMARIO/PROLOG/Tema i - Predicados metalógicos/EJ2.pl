/*
Enunciado: Define misma_diag/4 para comprobar si dos casillas de ajedrez
están en la misma diagonal. Los argumentos son fila y columna de la primera
casilla y fila y columna de la segunda. Comprueba los tipos y que cada
coordenada esté en el rango del tablero.
*/

misma_diag(Fila1, Columna1, Fila2, Columna2) :-
    integer(Fila1),
    integer(Columna1),
    integer(Fila2),
    integer(Columna2),
    between(1, 8, Fila1),
    between(1, 8, Columna1),
    between(1, 8, Fila2),
    between(1, 8, Columna2),
    abs(Fila1 - Fila2) =:= abs(Columna1 - Columna2).

/*
?- misma_diag(1, 1, 4, 4).
true.

?- misma_diag(1, 1, 4, 5).
false.

?- misma_diag(0, 1, 4, 5).
false.

?- misma_diag(1.0, 1, 4, 4).
false.
*/
