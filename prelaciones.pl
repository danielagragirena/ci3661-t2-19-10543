% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Daniela Gragirena
%  Carnet: 19-10543
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).
prela(ci4721, ma1111).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)
% Verdadero si la materia A prela directa o indirectamente a la materia B.

prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :-
    prela(A, C), prelacion_total(C, B).

% cadena(?A, ?B, ?Camino)
% Camino es una lista de materias que comienza en A,
% termina en B y contiene prelaciones directas consecutivas.

cadena(A, B, [A, B]) :- prela(A, B).
cadena(A, B, [A | As]) :-
    prela(A, C), cadena(C, B, As).

% no_miembro(+X, +Lista)
% Verdadero si el átomo X no es ningún elemento de la lista de átomos L.

no_miembro(_, []).
no_miembro(X, [Y | Ys]) :-
    X \== Y, no_miembro(X, Ys).

% cadena_segura(+A, ?B, ?Camino)
% Camino es una cadena de prelaciones desde A hasta B.

cadena_segura(A, B, Camino) :-
    segura_aux(A, B, Camino, [A]).

% segura_aux(+A, ?B, ?Camino, +Visitados)
% Camino conecta A con B sin repetir materias de Visitados.

segura_aux(A, B, [A, B], Visitados) :-
    prela(A, B),
    no_miembro(B, Visitados).

segura_aux(A, B, [A | Camino], Visitados) :-
    prela(A, C),
    no_miembro(C, Visitados),
    segura_aux(C, B, Camino, [C | Visitados]).
    