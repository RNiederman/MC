# https://possiblywrong.wordpress.com/2019/01/09/identical-packs-of-skittles/

import gc
import time
import numpy as np
from joblib import Parallel, delayed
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


cores = 5
runs = 25000

gc.collect()

starter = time.perf_counter()
z = Parallel(n_jobs=cores)(delayed(skittles)(5, 60, 4) for j in range(runs))
stopper = time.perf_counter()

run_time = stopper - starter
m, s = divmod(round(run_time), 60)
print(f'{m:02d}:{s:02d}')

print()
print(f"{mean(z):.2f}", min(z), mode(z), f"{max(z):,}", sep=" | ")

bin_count = max(z)
plt.hist(z, density=False, bins=bin_count, color='forestgreen')
plt.show()

# https://possiblywrong.wordpress.com/2019/04/06/follow-up-i-found-two-identical-packs-of-skittles-among-468-packs-with-a-total-of-27740-skittles/
