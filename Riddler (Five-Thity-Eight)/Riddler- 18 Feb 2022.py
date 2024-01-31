# https://fivethirtyeight.com/features/can-you-find-the-luckiest-coin/
import numpy as np
from tqdm import trange


def lucky_coin(coin_count=1000000, prob=0.5):
    coins = coin_count
    while coins > 1:
        temp = np.random.binomial(coins, prob)
        coins = temp
    return coins


c = 10**6
p = 1/2
n = 10**6
multi = 10
n *= multi

z = 0

bf = "{desc}: {percentage:.0f}%|{bar}| {n:,}/{total:,} [{elapsed}<{remaining}]"

for i in trange(n, bar_format=bf):
    z += lucky_coin(c, p)

print()
print(f'{z/n:.5%}')
# 72.13475% (1/(2ln(2)))
# https://fivethirtyeight.com/features/can-you-visualize-the-vertex/
