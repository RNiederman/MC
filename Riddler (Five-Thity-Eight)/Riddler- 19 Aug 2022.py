# https://fivethirtyeight.com/features/can-you-find-your-pills/

import random
from tqdm import trange


def riddler_pills(dose=1.5, days=10):
    days2 = days - 1
    pills = dose * days

    bottle = [1] * int(pills)

    for d in range(days2):
        random.shuffle(bottle)

        draw = bottle[:2]
        bottle = bottle[2:]
        check_sum = sum(draw)

        if check_sum < dose:
            draw = draw + bottle[:1]
            bottle = bottle[1:]
            check_sum = sum(draw)

        put_back = check_sum - dose
        if put_back > 0:
            bottle = bottle + [put_back]

    draw = bottle[:2]
    check_sum = sum(draw)

    return check_sum == dose


n = 10**6
multi = 5
n *= multi

bf = "{desc}: {percentage:.0f}%|{bar}| {n:,}/{total:,} [{elapsed}<{remaining}]"

z = 0
for i in trange(n, bar_format=bf):
    z += riddler_pills(1.5, 10)

print()
print(f'{(z / n):.2%}')
# 79 percent (80,529/101,920)
# https://fivethirtyeight.com/features/can-you-escape-the-traffic-jam-again/
