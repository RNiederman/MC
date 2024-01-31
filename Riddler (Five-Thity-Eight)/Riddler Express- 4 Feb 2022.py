# https://fivethirtyeight.com/features/a-riddle-that-will-make-you-scream/

from random import sample
from tqdm import trange


def scream(cast_size=3):
    a = ['CC', 'DA', 'NC', 'HB', 'TH']
    c = set(a[:cast_size])
    g = set(sample(a, cast_size))
    diff = len(c.difference(g))
    return diff <= 1


z = 0
runs = 10**6
bf = "{desc}: {percentage:.0f}%|{bar}| {n:,}/{total:,} [{elapsed}<{remaining}]"

for i in trange(runs, bar_format=bf):
    z += scream()
print()

print(f'{(z / runs):.2%}')
# 70 percent 

# https://fivethirtyeight.com/features/can-you-prime-the-cube/
