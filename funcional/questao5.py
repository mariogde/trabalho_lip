from functools import reduce

print(reduce(lambda acc, x: acc + x**2, range(1, int(input()) + 1), 0))