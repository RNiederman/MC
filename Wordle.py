import re
import string
import pandas as pd


class Wordler:

    def __init__(self):
        self.mwlord_length = 5

        self.o = None
        self.i = None
        self.a = None
        self.df = None

        # Load the master word list
        # u = 'https://norvig.com/ngrams/enable1.txt'
        wp = 'C:/Dev/Python_Projects/MC/data/enable1.txt'
        f = open(wp)
        self.mwl = f.read().upper().split()
        self.mwl = list(map(lambda word: word.upper(), self.mwl))
        self.mwl = list(map(lambda word: word.translate(
            str.maketrans('', '', string.punctuation)), self.mwl))
        self.mwl = list(filter(lambda word: len(word) == self.mwlord_length, self.mwl))

    def update_letters(self, omt, iclude, akey):
        self.a = ''.join(akey.split())
        self.a = self.a[:self.mwlord_length].upper()
        self.a = re.sub('[^A-Z]', '?', self.a)

        self.o = omt.upper()
        self.o = re.sub('[^A-Z]', '', self.o)

        self.i = iclude.upper()
        self.i = re.sub('[^A-Z]', '', self.i)
        a2 = re.sub('[?]', '', self.a)
        self.i = self.i + a2

    def filter_word_list(self):
        headers = ['Word', 'New Lttrs', 'Vowels', 'Score']
        self.df = pd.DataFrame(columns=headers)

        w = self.mwl

        if self.a != '?????':
            patt = self.a.replace('?', '[A-Z]{1}')
            r = re.compile(patt)
            w = list(filter(r.match, w))

        for lttr in self.o:
            w = [word for word in w if lttr not in word]

        for lttr in self.i:
            w = [word for word in w if lttr in word]

        nlc = []
        y = set(self.a)
        z = set(self.i)
        for word in w:
            x = set(word)
            q = x.difference(y).difference(z)
            nlc.append(len(q))

        vowels = list(map(self.vowel_count, w))
        scrab = list(map(self.scrabble_score, w))
        df_raw = {'Word': w, 'New Lttrs': nlc, 'Vowels': vowels, 'Score': scrab}
        temp = pd.DataFrame(df_raw)
        self.df = pd.concat([self.df, temp])
        self.df = self.df.sort_values(['New Lttrs', 'Score', 'Vowels', 'Word'],
                                      ascending=(False, True, False, True))

    def error_checker(self):
        overlap = set(self.o).intersection(self.i)
        if len(overlap) > 0:
            warn = 'Warning: These letters exist in both the omission and inclusion sets: % s' % (str(sorted(overlap)))
            print(warn)
            print()

    def show_results(self):
        rws = len(self.df)
        if rws > 0:
            pd.set_option('display.max_rows', rws)
            display(self.df)
        else:
            sad_emoji_face = '\U0001F61F'
            no_words_message = 'No words exist based on inputs.'
            print(no_words_message)
            print(sad_emoji_face)

    @staticmethod
    def vowel_count(word):
        vwels = 'AEIOU'
        st = set(word.upper())
        vc = 0
        for v in vwels:
            vc += v in st
        return vc

    @staticmethod
    def scrabble_score(word):
        scrob_d = {'A': 1, 'B': 3, 'C': 3, 'D': 2, 'E': 1, 'F': 4, 'G': 2,
                   'H': 4, 'I': 1, 'J': 8, 'K': 5, 'L': 1, 'M': 3, 'N': 1,
                   'O': 1, 'P': 3, 'Q': 10, 'R': 1, 'S': 1, 'T': 1, 'U': 1,
                   'V': 4, 'W': 4, 'X': 8, 'Y': 4, 'Z': 10}

        uword = word.upper()
        sc = 0
        for scrab_letter in uword:
            sc += scrob_d.get(scrab_letter, 0)
        return sc
