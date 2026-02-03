import random
from tqdm import trange


def russian_roulette(chambers=6):
    bullet1 = random.randint(1, chambers - 2)
    # First bullet can only be in 2nd - 5th position
    bullet2 = bullet1 + 1

    gun = [1] * chambers
    gun[bullet1] = 0
    gun[bullet2] = 0

    # No Spin
    ns = gun[1]

    # Spin
    ch = random.randint(0, chambers-1)
    sp = gun[ch]
    return[ns, sp]


trials = 10**6

no_spin = 0
spin = 0

for _ in trange(trials, unit_scale=True):
    z = russian_roulette(6)
    no_spin += z[0]
    spin += z[1]

print()
print(f'No Spin -> {no_spin/trials:.2%}')
print(f'Spin -> {spin/trials:.2%}')
