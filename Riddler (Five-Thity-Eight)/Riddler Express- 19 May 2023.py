# https://fivethirtyeight.com/features/how-much-money-can-you-pull-out-of-a-hat/
import numpy as np
from tqdm import trange


def old_format(home_odds=0.6):
    # 2-3-2
    away_odds = 1 - home_odds
    odds = 2 * [home_odds] + 3 * [away_odds] + 2 * [home_odds]
    g = 7 * [1]

    games = np.random.binomial(g, odds, 7)
    win_total = sum(games)
    return win_total >= 4


def new_format(home_odds=0.6):
    # 2-2-1-1-1
    away_odds = 1 - home_odds
    odds = 2 * [home_odds] + 2 * [away_odds] + \
          [home_odds] + [away_odds] + [home_odds]
    g = 7 * [1]

    games = np.random.binomial(g, odds, 7)
    win_total = sum(games)
    return win_total >= 4



trials = 10**6
multi = 5
trials *= multi

d = 0.6
old = 0
new = 0

bf = "{desc}: {percentage:.0f}%|{bar}| {n:,} / {total:,} [{elapsed}<{remaining}]"

for j in trange(trials, bar_format=bf):
    o = old_format(d)
    n = new_format(d)
    old += o
    new += n
print()

print(f'Old Wins: {old:,}')
print(f'New Wins: {new:,}')
print()
print(f'Old Win Perc: {old / trials:.2%}')
print(f'New Win Perc: {new / trials:.2%}')

# Both formats have the same chance of winning
# 53.2 percent probability of winning (8,313/15,625)
# https://fivethirtyeight.com/features/can-you-game-the-currency-exchange/

