# https://fivethirtyeight.com/features/can-you-game-the-currency-exchange/
import numpy as np
from tqdm import trange
from joblib import Parallel, delayed
from collections import Counter
from matplotlib import pyplot as plt


def parking_lot_sim(spots=10, early_birds=3, stragglers=9, start=10, end=15):
    parking_spots = spots

    eb_departs = np.random.uniform(low=start, high=end, size=(early_birds,))
    depart_vals = np.repeat(-1, early_birds, axis=None)

    st_arrives = np.random.uniform(low=start, high=end, size=(stragglers,))
    arrive_vals = np.repeat(1, stragglers, axis=None)

    combo_keys = np.concatenate((eb_departs, st_arrives), axis=0, out=None,
                                dtype=None, casting="same_kind")
    combo_vals = np.concatenate((depart_vals, arrive_vals), axis=0, out=None,
                                dtype=None, casting="same_kind")

    d = {}
    for k, v in zip(combo_keys, combo_vals):
        d[k] = v

    combo = np.sort(combo_keys, axis=-1, kind=None)
    success = 0

    for t in combo:
        adder = d.get(t, 0)
        parking_spots += adder
        if adder == 1 and parking_spots <= spots:
            success += 1
        parking_spots = min(parking_spots, spots)

    odds = success / stragglers
    return odds


n = 10**6
multi = 25
n *= multi
bf = "{desc}: {percentage:.0f}%|{bar}| {n:,}/{total:,} [{elapsed}<{remaining}]"

z = Parallel(n_jobs=-1)(delayed(parking_lot_sim)() 
                        for i in trange(n, bar_format=bf))
print()

mn = sum(z)/n
print(f'Odds of a Straggler Finding a Spot: {mn:.2%}')
# 29.3% (581/1,980)

bin_counts = Counter(z)
for key, val in bin_counts.most_common():
    print('{:.2%}: {:,}'.format(key, val))
plt.hist(z, density=True, bins=len(bin_counts), color='royalblue')
plt.show()

# https://fivethirtyeight.com/features/can-you-calculate-the-long-shot/
