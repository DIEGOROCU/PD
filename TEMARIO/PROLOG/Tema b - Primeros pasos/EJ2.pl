/*
Enunciado: Explica las consultas sobre parentescos de la base de conocimientos
del tema: abuela(eva, pat), antepasada(eva, sue), prima(X, eva),
hermana(X, Y) y madrastra(sue, Y). Predice y comprueba sus resultados.
*/

madre(eva, mia).
madre(eva, liz).
madre(mia, ann).
madre(mia, pat).
madre(pat, amy).
madre(ann, sue).

abuela(X, Y) :-
    madre(X, HX),
    madre(HX, Y).

hermana(X, Y) :-
    madre(M, X),
    madre(M, Y),
    X \== Y.

tia(X, Y) :-
    madre(MY, Y),
    hermana(X, MY).

prima(X, Y) :-
    madre(MX, X),
    madre(MY, Y),
    hermana(MX, MY).

antepasada(X, Y) :-
    madre(X, Y).
antepasada(X, Y) :-
    madre(X, HX),
    antepasada(HX, Y).

/*
?- abuela(eva, pat).
true.

?- antepasada(eva, sue).
true.

?- prima(X, eva).
false.

?- hermana(X, Y).
X = mia, Y = liz ;
X = liz, Y = mia ;
X = ann, Y = pat ;
X = pat, Y = ann ;
false.

?- madrastra(sue, Y).
ERROR: Unknown procedure: madrastra/2
La base de conocimientos del enunciado no define madrastra/2.
*/