/*
Enunciado: Define ultimo/2 para que ultimo(X, Lista) sea cierto cuando X es
el último elemento de Lista. Por ejemplo, ultimo(3, [1,2,3]) debe ser cierto
y ultimo(X, [1,2,3]) debe encontrar X = 3.
*/

ultimo(X, [X]).
ultimo(X, [_|Xs]) :-
    ultimo(X, Xs).

/*
?- ultimo(3, [1, 2, 3]).
true.

?- ultimo(X, [1, 2, 3]).
X = 3.
*/
