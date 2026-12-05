% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Daniela Gragirena
%  Carnet: 19-10543
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Comprimida representa las secuencias de elementos iguales
% consecutivos de Lista mediante pares Elemento-Cantidad.

comprimir([], []).
comprimir([X | Xs], [X-N | Comprimida]) :-
    verif_cantidad(X, Xs, 1, N, Resto),
    comprimir(Resto, Comprimida).

% verif_cantidad(+Elemento, +Lista, +Ac, -N, -Resto)
% N es la cantidad acumulada de apariciones consecutivas de
% Elemento y Resto es la lista que queda después de contarlas.

verif_cantidad(_, [], N, N, []).
verif_cantidad(X, [Y | Ys], Ac, N, Resto) :-
    X == Y,
    Ac1 is Ac + 1,
    verif_cantidad(X, Ys, Ac1, N, Resto).
verif_cantidad(X, [Y | Ys], Ac, Ac, [Y | Ys]) :-
    X \== Y.

% expandir(+Comprimida, ?Lista)
% Verdadero si Lista contiene los elementos de Comprimida
% repetidos según las cantidades indicadas.

expandir([], []).
expandir([X-N | Xs], Lista) :-
    N > 0,
    repetir(X, N, Repetidos),
    expandir(Xs, Resto),
    append(Repetidos, Resto, Lista).


% repetir(+Elemento, +Cantidad, ?Lista)
% Verdadero si Lista contiene Cantidad repeticiones de Elemento.

repetir(_, 0, []).
repetir(X, N, [X | Xs]) :-
    N > 0,
    N1 is N - 1,
    repetir(X, N1, Xs).