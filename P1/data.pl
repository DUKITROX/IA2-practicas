% Clases y subclases
subclase(mamifero, animal).
subclase(ave, animal).
subclase(reptil, animal).
subclase(pez, animal).
subclase(perro, mamifero).
subclase(gato, mamifero).
subclase(murcielago, mamifero).
subclase(tiburon, pez).
subclase(pinguino, ave).

% Instancias
instancia(toby, perro).
instancia(tricky, gato).
instancia(tiburcio, tiburon).
instancia(linuxin, pinguino).
instancia(dracula, murcielago). 

% Propiedades generales
prop(animal, necesita, oxigeno).

% Mamíferos
prop(mamifero, sangre, caliente).
prop(mamifero, tiene, pelo). 

% Aves
prop(ave, sangre, caliente).
prop(ave, puede_volar, si).

% Reptiles
prop(reptil, sangre, fria).

% Peces
prop(pez, vive_en, agua).
prop(pez, sangre, fria).

% Excepciones a nivel de clase
prop(pinguino, puede_volar, no).
prop(murcielago, puede_volar, si).

% Órganos para subpropiedades
prop(toby, tiene_oreja, oreja_izq).
prop(toby, tiene_oreja, oreja_der).
prop(tricky, tiene_oreja, oreja_izq).

% Subpropiedades
subpropiedad(tiene_oreja, tiene_cabeza).
subpropiedad(tiene_cabeza, tiene_cuerpo). 

% EJ1
subclase_t(C1, C2) :- subclase(C1, C2). %caso base directo
subclase_t(C1, C2) :- subclase(C1, C3), subclase_t(C3, C2). %caso recursivo)))))

% EJ2
es_un(X, C) :- instancia(X, C).
es_un(X, C) :- instancia(X, C1), subclase_t(C1, C). %instancia -> clase

es_un(X, C) :- subclase_t(X, C). %clase -> superclase)))))))

% EJ3
tiene(X, A, V) :- prop(X, A, V). %hecho explícito
tiene(X, A, V) :- es_un(X, Y), prop(Y, A, V). %hereda el hecho)))))

% EJ4
subpropiedad_t(P1, P2) :- subpropiedad(P1, P2). %caso base directo
subpropiedad_t(P1, P2) :- subpropiedad(P1, P3), subpropiedad_t(P3, P2). %caso recursivo)))))

% EJ5
tiene(X, P2, V) :- instancia(X, _), subpropiedad_t(P1, P2), tiene(X, P1, V). %X no es una clase, P2 es subpropiedad de P1 y X tiene P1))))

% EJ6
%\+ tiene(linuxin, tiene, pelo): devuelve true porque no existe ningun hecho que diga que un pingüino, un ave o un animal tiene pelo y tener pelo no es subpropiedad de nada

%\+ tiene(windowsin, tiene, pelo): devuelve true porque windowsin no existe, por lo que cualquier consulta sobre él fallará y su negación es verdadera))

