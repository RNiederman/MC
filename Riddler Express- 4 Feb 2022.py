# https://fivethirtyeight.com/features/a-riddle-that-will-make-you-scream/
import time as tm
from random import sample
from tqdm import tqdm


def scream(cast_size=3):
    a = ['CC', 'DA', 'NC', 'HB', 'TH']
    c = set(a[:cast_size])
    g = set(sample(a, cast_size))
    diff = len(c.difference(g))
    return diff <= 1


z = 0
runs = 10**6
starter = tm.time()

for i in tqdm(range(runs)):
    z += scream()

stopper = tm.time()

print(f'{(z / runs):.2%}')
print(f'{(stopper - starter):.2f} seconds')

# https://fivethirtyeight.com/features/can-you-prime-the-cube/
