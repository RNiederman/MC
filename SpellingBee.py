import re
import sys
import pandas as pd
import string as st
from urllib.request import urlopen


def unique_letters(word):
    a = set(word)
    b = len(a)
    return b


def spelling_bee_points(wrd):
    ul = unique_letters(wrd)
    wl = len(wrd)
    pts = wl if wl > 4 else 1
    panagram = (ul == 7) * 7
    pts = pts + panagram
    return pts


class SpellingBee:

    def __init__(self, letters):
        self.L = letters.upper()
        self.letters_reqd = 7
        self.url = 'https://norvig.com/ngrams/enable1.txt'

        self.f = urlopen(self.url)
        self.w = self.f.read().decode('utf-8').upper().split()
        self.w = list(filter(lambda word1: len(word1) >= 4, self.w))
        self.w = list(filter(lambda word2: "S" not in word2, self.w))
        self.u = list(map(unique_letters, self.w))
        self.p = list(map(spelling_bee_points, self.w))

        self.d = {'Word':  self.w, 'Unique Letters':  self.u, 'Score':  self.p}
        self.mwl = pd.DataFrame(self.d)
        self.mwl = self.mwl[(self.mwl['Unique Letters']) <= 7]
        self.mwl = self.mwl.sort_values(['Score', 'Word'], ascending=(False, True))

        self.hc = pd.DataFrame()
        self.word_count = 0

    def filt_process(self):
        ltrs = self.L.upper()
        ltrs = re.findall("[A-Z]", ltrs)
        center = ltrs[0]
        self.hc = self.mwl[self.mwl['Word'].str.contains(center)]
        alphabet = set(st.ascii_uppercase)
        bad_letters = alphabet.difference(set(ltrs))
        for bd_lttr in bad_letters:
            self.hc = self.hc[~self.hc['Word'].str.contains(bd_lttr)]
        cols = [0, 2]
        self.hc = self.hc[self.hc.columns[cols]]

    def show_stats(self):
        panagrams = self.hc[self.hc['Score'] >= 14]
        print(f"Panagrams: {len(panagrams)}")
        print(f"Total Points: {sum(self.hc['Score'])}")
        self.word_count = len(self.hc)
        print(f"Words: {self.word_count}")

    def show_soln(self):
        print()
        pd.set_option('display.max_rows', self.word_count)
        display(self.hc)

