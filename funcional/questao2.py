def unicos(lista, original):
    if not lista:
        return []
    return (
        ([lista[0]] if original.count(lista[0]) == 1 else [])
        + unicos(lista[1:], original)
    )

print(*(lambda l: unicos(l, l))(list(map(int, input().split()))))