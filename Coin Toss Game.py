import numpy as np

cost = 5
prize = 100
flips = 5
prob = 1/2
trials = 5000

games = list(np.random.binomial(flips, prob, size=trials))
wins = sum(1 for g in games if g in [0, flips])
net = (wins * prize) - (trials * cost)

print(f'${net:,}')
