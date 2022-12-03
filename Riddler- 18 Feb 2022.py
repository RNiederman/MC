# -*- coding: utf-8 -*-
# https://fivethirtyeight.com/features/can-you-find-the-luckiest-coin/
import numpy as np
from tqdm import tqdm


def lucky_coin(coin_count=1000000, prob=0.5):
    coins = coin_count
    while coins > 1:
        temp = np.random.binomial(coins, prob)
        coins = temp
    return coins


c = 10**6
p = 1/2
n = 10**6
multi = 50
n = n * multi

z = 0

for i in tqdm(range(n)):
    z += lucky_coin(c, p)

print(f'{z/n:.5%}')
# 72.13539633235218%
# https://fivethirtyeight.com/features/can-you-visualize-the-vertex/
