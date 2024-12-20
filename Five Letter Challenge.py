import string
import time as tm
from urllib.request import urlopen

flip_key = {'I': 'I', 'O': 'O',
            'S': 'S', 'H': 'H', 'N': 'N',
            'Z': 'Z', 'X': 'X',
            'W': 'M', 'M': 'W'}


def flipper(s, dummy_char='~'):
    flipped_s = ''
    for ltr in reversed(s):
        new_l = flip_key.get(ltr, dummy_char)
        flipped_s = flipped_s + new_l

    return flipped_s


word_length = 5
u = 'https://norvig.com/ngrams/enable1.txt'

starter = tm.perf_counter()

wp = 'C:/Dev/Python_Projects/MC/data/enable1.txt'
f = open(wp)

w1 = f.read().upper().split()
w1 = list(map(lambda word0: word0.translate(str.maketrans('', '', string.punctuation)), w1))
w1 = list(filter(lambda word1: len(word1) == word_length, w1))

w2 = []
for w in w1:
    flipped_w = flipper(w)
    w2.append(flipped_w)

w3 = [i for i, j in zip(w1, w2) if i == j]

stopper = tm.perf_counter()
run_time = stopper - starter
mn, sc = divmod(round(run_time), 60)

print(w3)
print(f'{mn:02d}:{sc:02d}')
