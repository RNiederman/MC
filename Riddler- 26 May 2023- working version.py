# https://fivethirtyeight.com/features/can-you-game-the-currency-exchange/
import numpy as np


spots = 10
early_birds = 3
stragglers = 9
start = 10
end = 15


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
    print(adder)
    parking_spots += adder
    if adder > 0 and parking_spots <= spots:
        success += 1
    parking_spots = min(parking_spots, spots)
    
odds = success / stragglers
print(f'Odds of a Straggler Finding a Spot: {odds:.2%}')
