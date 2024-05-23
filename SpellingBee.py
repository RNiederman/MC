import re
import pandas as pd
import string as st


class SpellingBee:

    @staticmethod
    def spelling_bee_score(word, lttrs_rqd=7):
        s = set(word)
        ul = len(s)
        wl = len(word)
        pts = wl if wl > 4 else 1
        panagram = ul == lttrs_rqd
        pts += panagram * 7
        return ul, pts, panagram

    def __init__(self, letters):
        self.L = letters.upper()
        self.word_count = 0

        letters_reqd = 7

        # url = 'https://norvig.com/ngrams/enable1.txt'
        wp = 'C:/Dev/Python_Projects/MC/data/enable1.txt'

        f = open(wp)

        w = f.read().upper().split()
        w = list(filter(lambda word1: len(word1) >= 4, w))
        w = list(filter(lambda word2: 'S' not in word2, w))
        sb = list(map(self.spelling_bee_score, w))
        u, p, pgram = zip(*sb)

        d = {'Word': w, 'Unique Letters': u, 'Score': p, 'Panagram': pgram}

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

    def show_stats(self):
        panagrams = self.mwl[self.mwl['Score'] >= 14]
        print(f"Panagrams: {len(panagrams)}")
        print(f"Total Points: {sum(self.mwl['Score'])}")
        self.word_count = len(self.mwl)
        print(f'Words: {self.word_count}')

    def show_soln(self):
        print()
        pd.set_option('display.max_rows', self.word_count)
        display(self.mwl.drop('Unique Letters', axis=1))

