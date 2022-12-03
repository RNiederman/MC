# https://fivethirtyeight.com/features/can-you-crawl-around-the-cone/
import numpy as np
from tqdm import tqdm


def riddler_exp_20220304(draws=3, p=0.5, sides=6, cards=52):
    hearts = cards / 4

    coin_wins = sum(np.random.choice([True, False], size=draws, replace=True,
                                     p=[p, 1-p]))

    dice_toss = np.random.randint(1, sides+1, draws)
    dice_wins = sum((dice_toss == 1) + (dice_toss == sides))

    card_draw = np.random.randint(1, cards+1, draws)
    card_wins = sum(card_draw <= hearts)

    tester = coin_wins == dice_wins == card_wins
    return tester


n = 10**6
multi = 1
n = n * multi

z = 0
for i in tqdm(range(n)):
    j = i + 1
    z += riddler_exp_20220304()

q = z/n
print(f'{q:.2%}')
# 9.77%
print(f'{1351/13824:.2%}')

# https://fivethirtyeight.com/features/can-you-score-some-basketball-tickets/
