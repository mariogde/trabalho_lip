def sem_repeticao(lista):
    if not lista:
        return []
    return [lista[0]] + sem_repeticao(
        list(filter(lambda x: x != lista[0], lista[1:]))
    )

print(
    *sem_repeticao(
        (lambda l: list(filter(lambda x: x % 2 == 0 and l.count(x) >= 3, l)))(
            list(map(int, input().split()))
        )
    )
)