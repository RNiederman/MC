import re
import string
import pandas as pd
from urllib.request import urlopen


def vowel_count(word):
    vwels = 'AEIOU'
    st = set(word.upper())
    vc = 0
    for v in vwels:
        vc += v in st
    return vc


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


def unique_letters2(word, letter_set1, letter_set2):
    x = set(word.upper())
    y = set(letter_set1)
    z = set(letter_set2)
    q = x.difference(y).difference(z)
    return len(q)


class Wordler:

    def __init__(self, omt, iclude, akey):
        word_length = 5
        u = 'https://norvig.com/ngrams/enable1.txt'

        f = urlopen(u)
        self.w = f.read().decode('utf-8').upper().split()
        self.w = list(map(lambda word: word.upper(), self.w))
        self.w = list(map(lambda word: word.translate(
            str.maketrans('', '', string.punctuation)), self.w))
        self.w = list(filter(lambda word: len(word) == word_length, self.w))

        a = ''.join(akey.split())
        a = a[:word_length].upper()
        a = re.sub('[^A-Z]', '?', a)

        self.o = omt.upper()
        self.o = re.sub('[^A-Z]', '', self.o)

        self.i = iclude.upper()
        self.i = re.sub('[^A-Z]', '', self.i)
        a2 = re.sub('[?]', '', a)
        self.i = self.i + a2

        headers = ['Word', 'New Lttrs', 'Vowels', 'Score']
        self.df = pd.DataFrame(columns=headers)

        for lttr in self.o:
            self.w = [word for word in self.w if lttr not in word]

        for lttr in self.i:
            self.w = [word for word in self.w if lttr in word]

        if a != '?????':
            patt = a.replace('?', '[A-Z]{1}')
            r = re.compile(patt)
            self.w = list(filter(r.match, self.w))

        nlc = []
        y = set(a)
        z = set(self.i)
        for word in self.w:
            x = set(word)
            q = x.difference(y).difference(z)
            nlc.append(len(q))

        vowels = list(map(vowel_count, self.w))
        scrab = list(map(scrabble_score, self.w))
        df_raw = {'Word': self.w, 'New Lttrs': nlc, 'Vowels': vowels, 'Score': scrab}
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
