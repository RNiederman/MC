from random import choices

GOATS = 10
GOAT_SET = range(GOATS)

prefs = choices(GOAT_SET, k=GOATS)
tower = [False] * GOATS
ledger = [GOATS] * GOATS

stopper = False

for g in GOAT_SET:
    if stopper:
        break
    p = prefs[g]

    while p < GOATS:
        tester = tower[p]
        if tester:
            # Goat moves up a floor
            p += 1
        else:
            # Goat settles in to the unoccupied floor
            tower[p] = True
            ledger[g] = p
            break
    stopper = p >= GOATS

tester = all(tower)

print()
print(tester)
print(sum(tower))
print(sorted(ledger))
