from functools import reduce

print(
    reduce(
        lambda acc, x: acc * x,
        filter(lambda x: x > 0, map(int, input().split())),
        1
    )
)