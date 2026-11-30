/*
Enunciado: Predice y comprueba las respuestas de las consultas:
  f(X) = f(Y), X == Y.
  X == Y, X = Y.
  f(X,Y) =@= f(Y,X).
  2 + 3 = 5.
  2 + 3 is 5.
  5.0 is 2 + 3.
  5.0 =:= 2 + 3.
  X = 1 + 1, Y is X + 1.
*/

/*
?- f(X) = f(Y), X == Y.
true.

?- X == Y, X = Y.
false.

?- f(X, Y) =@= f(Y, X).
true.

?- 2 + 3 = 5.
false.

?- 2 + 3 is 5.
false.

?- 5.0 is 2 + 3.
false.

?- 5.0 =:= 2 + 3.
true.

?- X = 1 + 1, Y is X + 1.
X = 1+1,
Y = 3.

La unificación (=) compara términos sin evaluarlos; ==/2 exige identidad
previa. =@=/2 permite renombrar variables, =:=/2 evalúa ambos lados y is/2
evalúa solo el lado derecho antes de unificar el resultado con el izquierdo.
*/
