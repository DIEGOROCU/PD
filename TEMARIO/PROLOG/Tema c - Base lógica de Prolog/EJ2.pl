/*
Enunciado: Escribe en Prolog la fórmula
  para todo x,y: (existe z (madre(x,z) y abuela(z,y))) implica bisabuela(x,y).
Añade definiciones de madre/2 y abuela/2 y comprueba algunas consultas.
*/

madre(eva, mia).
madre(mia, ann).
madre(ann, sue).
madre(eva, liz).
madre(liz, pat).

abuela(X, Y) :-
    madre(X, Z),
    madre(Z, Y).

bisabuela(X, Y) :-
    madre(X, Z),
    abuela(Z, Y).

/*
?- bisabuela(eva, sue).
true.

?- bisabuela(eva, pat).
false.

?- bisabuela(X, sue).
X = eva.
*/
