/*
Enunciado: Escribe como hechos la tabla de multiplicar en los enteros módulo
3. Comprueba con consultas que ninguno de los tres argumentos tiene que
estar instanciado para obtener soluciones.
*/

producto_mod3(0, 0, 0).
producto_mod3(0, 1, 0).
producto_mod3(0, 2, 0).
producto_mod3(1, 0, 0).
producto_mod3(1, 1, 1).
producto_mod3(1, 2, 2).
producto_mod3(2, 0, 0).
producto_mod3(2, 1, 2).
producto_mod3(2, 2, 1).

/*
?- producto_mod3(2, Y, Z).
Y = 0, Z = 0 ;
Y = 1, Z = 2 ;
Y = 2, Z = 1.

?- producto_mod3(X, 2, 1).
X = 2.

?- producto_mod3(X, Y, Z).
La consulta enumera los nueve hechos y, por tanto, instancia los tres
argumentos sin exigir que ninguno se proporcione de antemano.
*/