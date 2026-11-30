/*
Enunciado: Crea una base de conocimientos con datos de películas, actores y
directores. Añade varios hechos actua(Persona, Pelicula) y dirige(Persona,
Pelicula), y define colaboran/2 para que sea cierto cuando dos personas hayan
participado en una misma película.
*/

actua(ana, matrix).
actua(luis, matrix).
actua(ana, origen).
actua(marta, origen).
actua(luis, coco).
actua(marta, coco).

dirige(lana, matrix).
dirige(christopher, origen).
dirige(lee, coco).

participa(Persona, Pelicula) :-
    actua(Persona, Pelicula).
participa(Persona, Pelicula) :-
    dirige(Persona, Pelicula).

colaboran(Persona1, Persona2) :-
    participa(Persona1, Pelicula),
    participa(Persona2, Pelicula),
    Persona1 \== Persona2.

/*
?- colaboran(ana, Quien).
Quien = luis ;
Quien = lana ;
Quien = marta ;
Quien = christopher ;
false.

?- colaboran(lana, Quien).
Quien = ana ;
Quien = luis ;
false.
*/
