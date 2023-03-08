import re
import pandas as pd
import string as st
from urllib.request import urlopen


def unique_letters(word):
    a = set(word)
    b = len(a)
    return b


def spelling_bee_points(wrd, lttrs_rqd=7):
    ul = unique_letters(wrd)
    wl = len(wrd)
    pts = wl if wl > 4 else 1
    panagram = (ul == lttrs_rqd) * 7
    pts = pts + panagram
    return pts


class SpellingBee:

    def __init__(self, letters):
        self.L = letters.upper()
        self.word_count = 0

        letters_reqd = 7
        url = 'https://norvig.com/ngrams/enable1.txt'

        f = urlopen(url)
        w = f.read().decode('utf-8').upper().split()
        w = list(filter(lambda word1: len(word1) >= 4, w))
        w = list(filter(lambda word2: 'S' not in word2, w))
        u = list(map(unique_letters, w))
        p = list(map(spelling_bee_points, w))

        d = {'Word':  w, 'Unique Letters':  u, 'Score':  p}

        self.mwl = pd.DataFrame(d)
        self.mwl = self.mwl[(self.mwl['Unique Letters']) <= letters_reqd]
        self.mwl = self.mwl.sort_values(['Score', 'Word'], ascending=(False, True))

    def filt_process(self):
        ltrs = re.findall('[A-Z]', self.L)
        center = ltrs[0]
        self.mwl = self.mwl[self.mwl['Word'].str.contains(center)]
        alphabet = set(st.ascii_uppercase)
        bad_letters = alphabet.difference(set(ltrs))
        for bd_lttr in bad_letters:
            self.mwl = self.mwl[~self.mwl['Word'].str.contains(bd_lttr)]
        cols = [0, 2]
        self.mwl = self.mwl[self.mwl.columns[cols]]

    def show_stats(self):
        panagrams = self.mwl[self.mwl['Score'] >= 14]
        print(f"Panagrams: {len(panagrams)}")
        print(f"Total Points: {sum(self.mwl['Score'])}")
        self.word_count = len(self.mwl)
        print(f'Words: {self.word_count}')

    def show_soln(self):
        print()
        pd.set_option('display.max_rows', self.word_count)
        display(self.mwl)

