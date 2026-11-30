/*
Enunciado: Traduce a lógica de primer orden las cláusulas hermana(X,X),
p :- q(X) y tia(X,Y) :- madre(MY,Y), madre(M,X), madre(M,MY). En el último
caso, identifica el problema y corrige la definición de tia/2.
*/

madre(eva, mia).
madre(eva, liz).
madre(mia, ann).
madre(mia, pat).

hermana(X, Y) :-
    madre(M, X),
    madre(M, Y),
    X \== Y.

tia(X, Y) :-
    madre(MY, Y),
    hermana(X, MY).

/*
Traducciones:
  hermana(X,X).:
    para todo x, hermana(x,x).

  p :- q(X).:
    para todo x, q(x) implica p; como x no aparece en p, equivale a
    (existe x tal que q(x)) implica p.

  tia(X,Y) :- madre(MY,Y), madre(M,X), madre(M,MY).:
    para todo x,y, si existen my,m tales que
    madre(my,y) y madre(m,x) y madre(m,my), entonces tia(x,y).

La tercera cláusula no excluye que X = MY. Así puede considerar tía a la
propia madre de Y. La definición corregida exige que X y MY sean hermanas
distintas mediante hermana/2 y X \== MY.

?- tia(liz, ann).
true.

?- tia(mia, ann).
false.
*/
