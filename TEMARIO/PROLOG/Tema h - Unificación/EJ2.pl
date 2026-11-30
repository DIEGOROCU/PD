/*
Enunciado: Aplica el algoritmo de Martelli-Montanari a los problemas de
unificación del apunte. x,y,z,w,v son variables; a,b son constantes:
  1. h(f(x),y,g(y,b)) = h(z,g(z,w),g(v,w))
  2. f(x,g(x)) = f(h(y),y)
  3. k(x,f(x),y) = k(y,f(a),b)
*/

/*
1. Descomponer los argumentos:
   f(x)=z, y=g(z,w), g(y,b)=g(v,w)
   La última ecuación da y=v y b=w. Sustituyendo:
   w=b, z=f(x), y=g(f(x),b), v=g(f(x),b).
   Unificador más general: {w=b, z=f(x), y=g(f(x),b), v=g(f(x),b)}.

?- unify_with_occurs_check(h(f(X), Y, g(Y, b)), h(Z, g(Z, W), g(V, W))).
Y = g(f(X), b),
Z = f(X),
W = b,
V = g(f(X), b).

2. Descomponer da x=h(y) e y=g(x). Al sustituir y en la primera ecuación,
   x=h(g(x)); x aparece dentro de su propio término, así que falla la
   comprobación de ocurrencia y no existe un unificador finito.

?- unify_with_occurs_check(f(X, g(X)), f(h(Y), Y)).
false.

3. Descomponer da x=y, f(x)=f(a) e y=b. Por tanto x=a e y=b, lo que obliga
   a que a=b. Al ser constantes distintas, el sistema no tiene solución.

?- unify_with_occurs_check(k(X, f(X), Y), k(Y, f(a), b)).
false.
*/
