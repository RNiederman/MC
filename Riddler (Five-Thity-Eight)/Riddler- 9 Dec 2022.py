# https://fivethirtyeight.com/features/can-you-win-the-riddler-football-playoff/

import numpy as np
from tqdm import trange
from statistics import mean, mode, median


def riddler_football_playoff():
    n_teams = 4
    teams = sorted(np.random.uniform(0, 1, n_teams), reverse=True)
    t1, t2, t3, t4 = teams

    # t1 is the highest seed / top quality team
    # t4 is the lowest seed / least quality team

    prob14 = t1/(t1 + t4)
    prob23 = t2/(t2 + t3)

    fav_win14 = bool(np.random.binomial(1, prob14))
    fav_win23 = bool(np.random.binomial(1, prob23))

    w14 = t1 if fav_win14 else t4
    w23 = t2 if fav_win23 else t3

    champ_prob = w14 / (w14 + w23)
    champ_winner = bool(np.random.binomial(1, champ_prob))
    champ = w14 if champ_winner else w23

    return champ


n = 10**6
multi = 5
n *= multi

q = []

bf = "{desc}: {percentage:.0f}%|{bar}| {n:,}/{total:,} [{elapsed}<{remaining}]"

for j in trange(n, bar_format=bf):
    z = riddler_football_playoff()
    q.append(z)

print()
print(f"{mean(q):.3f}", f"{median(q):.3f}", f"{mode(q):.3f}", sep=" | ")
print(f"{min(q):.3f}", f"{max(q):.3f}", sep=" | ")

# 0.674 average quality of the winning team
# https://fivethirtyeight.com/features/can-you-make-it-to-2023/
