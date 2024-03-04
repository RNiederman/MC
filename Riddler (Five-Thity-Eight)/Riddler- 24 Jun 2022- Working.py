from random import choices

GOATS = 10
GOAT_SET = range(GOATS)
ROOF = GOATS + 1

prefs = choices(GOAT_SET, k=GOATS)
tower = [False] * GOATS
ledger = [ROOF] * GOATS

for g in GOAT_SET:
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


goat_matches = sum(tower)
tester = goat_matches == GOATS

print()
print(tester)
print(goat_matches)
