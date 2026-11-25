from functools import reduce
from math import exp, log

print(
    *map(
        lambda v: int(v) if v.is_integer() else v,
        (lambda l: (
            min(l),
            round(exp(reduce(lambda acc, x: acc + log(x), l, 0) / len(l)), 10)
        ))(list(map(float, input().split())))
    )
)