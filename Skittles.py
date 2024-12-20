# https://possiblywrong.wordpress.com/2019/01/09/identical-packs-of-skittles/

import numpy as np
from joblib import Parallel, delayed
from tqdm import trange
from statistics import mean, mode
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


RUNS = 10**6
FLAVORS = 5
MEAN_PACK_SIZE = 60
PACK_SD = 4

z = Parallel(n_jobs=-2)(delayed(skittles)(FLAVORS, MEAN_PACK_SIZE, PACK_SD)
                        for j in trange(RUNS, unit_scale=True))

print()
print(f"{mean(z):.2f}", min(z), mode(z), f"{max(z):,}", sep=" | ")

bin_count = max(z)
plt.hist(z, density=False, bins=bin_count, color='forestgreen')
plt.show()

mn = round(mean(z))

# https://possiblywrong.wordpress.com/2019/04/06/follow-up-i-found-two-identical-packs-of-skittles-among-468-packs-with-a-total-of-27740-skittles/
