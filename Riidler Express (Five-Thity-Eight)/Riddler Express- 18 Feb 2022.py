# -*- coding: utf-8 -*-
# https://fivethirtyeight.com/features/can-you-find-the-luckiest-coin/
import numpy as np

n = 10**6
multi = 5
n = n * multi

yu = np.random.uniform(low=0.0, high=1.0, size=n)
me = np.random.uniform(low=0.1, high=0.8, size=n)

wins = me > yu

print(f'{sum(wins)/n:.2%}')
# 45%
# https://fivethirtyeight.com/features/can-you-visualize-the-vertex/
