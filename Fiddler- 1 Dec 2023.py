# https://thefiddler.substack.com/p/can-you-race-around-the-monopoly

import numpy as np
from tqdm import tqdm


def oligopoly(n_dice=2):
    spaces = []
    posn = 0
    while posn < 40:
        roll = sum(np.random.randint(low=1, high=7, size=n_dice))
        posn += roll
        spaces.append(posn)
    spaces = spaces[:-1]  # Remove the last entry
    bins = np.bincount(spaces, None, 40)
    return bins


dice = 3
games = 10**6

space_counts = np.zeros(40, dtype=int)
for game in tqdm(range(games)):
    g = oligopoly(dice)
    space_counts += g

space_counts = tuple(space_counts)
most_freq = max(space_counts)
space_number = space_counts.index(most_freq)
prob = most_freq / games

print(dice)
print()

print(space_number)
print(f'{prob:.2%}')

least_freq = min(space_counts[10:40])
space_number2 = space_counts.index(least_freq)

print()
print(space_number2)

print()
print(space_counts)

# https://thefiddler.substack.com/p/can-you-make-the-connection
