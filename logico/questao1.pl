:- encoding(utf8).

estacao(estacao1).
estacao(estacao2).
estacao(estacao3).
estacao(estacao4).
estacao(estacao5).

trecho(estacao1, estacao2).
trecho(estacao1, estacao3).
trecho(estacao2, estacao3).
trecho(estacao3, estacao4).
trecho(estacao4, estacao5).

ligada(A, B) :- trecho(A, B).
ligada(A, B) :- trecho(B, A).

grau(Estacao, Grau) :-
    findall(Vizinha, ligada(Estacao, Vizinha), Vizinhas),
    length(Vizinhas, Grau).

menor_vizinhanca(Estacoes, X) :-
    (   var(Estacoes)
    ->  findall(Estacao, estacao(Estacao), Estacoes)
    ;   true
    ),
    setof(Grau-Estacao,
          (member(Estacao, Estacoes), estacao(Estacao), grau(Estacao, Grau)),
          Pares),
    Pares = [MenorGrau-_|_],
    member(MenorGrau-X, Pares).

existe_caminho(Origem, Destino) :-
    estacao(Origem),
    estacao(Destino),
    once(busca_caminho(Origem, Destino, [Origem])).

busca_caminho(Destino, Destino, _).
busca_caminho(Atual, Destino, Visitadas) :-
    ligada(Atual, Proxima),
    \+ memberchk(Proxima, Visitadas),
    busca_caminho(Proxima, Destino, [Proxima|Visitadas]).
