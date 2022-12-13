# https://fivethirtyeight.com/features/can-you-win-the-riddler-football-playoff/

import numpy as np
from tqdm import tqdm
from statistics import mean
from matplotlib import pyplot as plt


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

    winner14 = t1 if fav_win14 else t4
    winner23 = t2 if fav_win23 else t3

    total_qual = winner14 + winner23

    return winner14, winner23, total_qual


n = 10**6

q1 = []
q2 = []
q3 = []

for j in tqdm(range(n)):
    z = riddler_football_playoff()
    q1.append(z[0])
    q2.append(z[1])
    q3.append(z[2])

print()
print(f"{mean(q1):.2f}", f"{mean(q2):.2f}", f"{mean(q3):.2f}", sep=" | ")

plt.hist(q1, density=True, color="darkgreen")
plt.show()

plt.hist(q2, density=True, color="grey")
plt.show()

plt.hist(q3, density=True, color="navy")
plt.show()
