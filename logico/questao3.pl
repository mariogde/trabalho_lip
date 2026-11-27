:- encoding(utf8).
:- table descendente/2.

masculino(antonio).
masculino(rafael).
masculino(felipe).
masculino(marcos).
masculino(miguel).

feminino(beatriz).
feminino(juliana).
feminino(camila).
feminino(clara).
feminino(helena).

progenitor(antonio, rafael).
progenitor(beatriz, rafael).
progenitor(antonio, juliana).
progenitor(beatriz, juliana).
progenitor(rafael, felipe).
progenitor(camila, felipe).
progenitor(rafael, clara).
progenitor(camila, clara).
progenitor(juliana, helena).
progenitor(marcos, helena).
progenitor(felipe, miguel).
progenitor(helena, miguel).

irmaos(X, Y) :-
    setof(Comum, (progenitor(Comum, X), progenitor(Comum, Y)), [_|_]),
    dif(X, Y).

irmao(X, Y) :- masculino(X), irmaos(X, Y).
irma(X, Y) :- feminino(X), irmaos(X, Y).

pai(X, Y) :- masculino(X), progenitor(X, Y).
mae(X, Y) :- feminino(X), progenitor(X, Y).

avo_ou_avou(X, Y) :-
    progenitor(X, Intermediario),
    progenitor(Intermediario, Y).

avou(X, Y) :- masculino(X), avo_ou_avou(X, Y).
avo(X, Y) :- feminino(X), avo_ou_avou(X, Y).

tio(X, Y) :- progenitor(P, Y), irmao(X, P).
tia(X, Y) :- progenitor(P, Y), irma(X, P).

primos(X, Y) :-
    progenitor(PX, X),
    progenitor(PY, Y),
    irmaos(PX, PY),
    dif(X, Y).

primo(X, Y) :- masculino(X), primos(X, Y).
prima(X, Y) :- feminino(X), primos(X, Y).

descendente(X, Y) :- progenitor(Y, X).
descendente(X, Y) :-
    progenitor(P, X),
    descendente(P, Y).
