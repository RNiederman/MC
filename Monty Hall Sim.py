# import numpy as np
# import pandas as pd
from random import sample
from tqdm import trange


def monty_hall(n_doors=3):
    choices = 2
    doors_to_open = n_doors - choices
    doors = range(n_doors)
    prize = set(sample(doors, 1))
    guess = set(sample(doors, 1))

    doors = set(doors)
    open_canidates = doors.difference(prize).difference(guess)
    opened = sample(list(open_canidates), doors_to_open)
    swap = doors.difference(guess).difference(opened)

    # p, g, s = np.array(tuple(prize) + tuple(guess) + tuple(swap)) + 1
    return [(prize == guess), (prize == swap)]  # , p, g, s]


z0 = []
z1 = []
# z2 = []
# z3 = []
# z4 = []

D = 3
TRIALS = 10**6

for i in trange(TRIALS, unit_scale=True):
    q = monty_hall(D)
    z0.append(q[0])
    z1.append(q[1])
    # z2.append(q[2])
    # z3.append(q[3])
    # z4.append(q[4])

# import pandas as pd
# def df_builder(col_vales, col_names):
#     zz = zip(col_names, col_vales)
#     dd = dict(zz)
#     data_frame = pd.DataFrame(dd)
#     return data_frame


# cols = ['Keep_Win', 'Swap_Win', 'Prize', 'Guess', 'Swap']
# v = [z0, z1, z2, z3, z4]
# mh_df = df_builder(v, cols)

# craps_df.set_option('display.max_rows', trials)
# print(craps_df)

print(f'Keep Win Perc: {sum(z0) / TRIALS:.2%}')
print(f'Swap Win Perc: {sum(z1) / TRIALS:.2%}')
