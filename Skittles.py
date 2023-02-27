# https://possiblywrong.wordpress.com/2019/01/09/identical-packs-of-skittles/

import gc
import numpy as np
from statistics import mean, mode
from tqdm import tqdm
from matplotlib import pyplot as plt


def skittles(flavors=5, mu=60, sigma=4):
    reg = set()
    i = 0
    while len(reg) == i:
        b = np.random.normal(mu, sigma)
        bag_size = round(b)
        flavs = np.random.randint(0, flavors, bag_size)
        flav_count = tuple(np.bincount(flavs))
        reg.add(flav_count)
        i += 1
    return i


z = []

runs = 50000
gc.collect()

for j in tqdm(range(runs)):
    temp = skittles(5, 60, 4)
    z.append(temp)

print(f'{mean(z):.2f}', min(z), mode(z), f'{max(z):,}', sep=' | ')

bin_count = max(z)
plt.hist(z, density=False, bins=bin_count, color='royalblue')
plt.show()

# https://possiblywrong.wordpress.com/2019/04/06/follow-up-i-found-two-identical-packs-of-skittles-among-468-packs-with-a-total-of-27740-skittles/
