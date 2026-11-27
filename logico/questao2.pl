:- encoding(utf8).

adiciona_fim(X, [], [X]).
adiciona_fim(X, [Cabeca|Cauda], [Cabeca|Resultado]) :-
    adiciona_fim(X, Cauda, Resultado).

remove_todos(_, [], []).
remove_todos(X, [X|Cauda], Resultado) :-
    remove_todos(X, Cauda, Resultado).
remove_todos(X, [Cabeca|Cauda], [Cabeca|Resultado]) :-
    dif(X, Cabeca),
    remove_todos(X, Cauda, Resultado).

inverte_lista(Lista, Invertida) :-
    inverte_com_acumulador(Lista, [], Invertida).

inverte_com_acumulador([], Acumulador, Acumulador).
inverte_com_acumulador([Cabeca|Cauda], Acumulador, Invertida) :-
    inverte_com_acumulador(Cauda, [Cabeca|Acumulador], Invertida).

conta_ocorrencias(_, [], 0).
conta_ocorrencias(X, [X|Cauda], N) :-
    conta_ocorrencias(X, Cauda, Restante),
    N is Restante + 1.
conta_ocorrencias(X, [Cabeca|Cauda], N) :-
    dif(X, Cabeca),
    conta_ocorrencias(X, Cauda, N).

ultimo(X, [X]).
ultimo(X, [_|Cauda]) :-
    ultimo(X, Cauda).
