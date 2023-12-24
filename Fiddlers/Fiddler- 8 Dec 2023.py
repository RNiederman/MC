# https://thefiddler.substack.com/p/can-you-make-the-connectionhttps://thefiddler.substack.com/p/can-you-make-the-connection

import random
import numpy as np
from tqdm import tqdm

groups = ['A', 'B', 'C', 'D'] * 4


def fiddler_connections():
    draw = random.sample(groups, k=4)
    a, b = np.unique(draw, return_counts=True)
    mx = max(b)

    return mx


trials = 10**7
ledger = np.zeros(4, dtype=int)

for game in tqdm(range(trials)):
    fc = fiddler_connections()
    idex = fc - 1
    ledger[idex] += 1

threes = ledger[2]
m = threes / trials
print(f'{m:.2%}')

np.set_printoptions(formatter={'float': '{:.2%}'.format})
percs = ledger/trials
print(percs)

# https://thefiddler.substack.com/p/dont-flip-out
