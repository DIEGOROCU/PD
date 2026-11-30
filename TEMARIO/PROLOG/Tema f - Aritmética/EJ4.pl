/*
Enunciado: Para los naturales de Peano definidos con nat/1, cero/0 y s/1,
define entre/3 para que el segundo argumento tome los valores comprendidos
entre el primero y el tercero, ambos incluidos.
*/

nat(cero).
nat(s(X)) :-
    nat(X).

suma(cero, Y, Y).
suma(s(X), Y, s(Z)) :-
    suma(X, Y, Z).

menor_o_igual_peano(cero, _).
menor_o_igual_peano(s(X), s(Y)) :-
    menor_o_igual_peano(X, Y).

entre(Desde, Desde, Hasta) :-
    menor_o_igual_peano(Desde, Hasta).
entre(Desde, Valor, Hasta) :-
    menor_o_igual_peano(s(Desde), Hasta),
    entre(s(Desde), Valor, Hasta).

/*
?- entre(cero, X, s(s(cero))).
X = cero ;
X = s(cero) ;
X = s(s(cero)).

?- entre(cero, s(cero), s(s(cero))).
true.
*/