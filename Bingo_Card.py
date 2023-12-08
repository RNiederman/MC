import os
import docx
import random
import numpy as np
import pandas as pd
from docx.shared import Pt


class BingoCard:

    def __init__(self, item_list1, item_list2, item_list3, weight_list, starting_number=0):
        self.list_a = item_list1
        self.list_b = item_list2
        self.list_c = item_list3
        self.a = weight_list[0]
        self.b = weight_list[1]
        self.c = weight_list[2]
        self.counter = starting_number
        self.bingo_df = pd.DataFrame([[0]])
        self.desktop_path = os.path.join(os.path.join(os.environ['USERPROFILE']), 'Desktop')
        self.doc_exists = False

    def randomize(self):
        random.shuffle(self.list_a)
        random.shuffle(self.list_b)
        random.shuffle(self.list_c)
        list25 = (self.list_a[:self.a] +
                  self.list_b[:self.b] +
                  self.list_c[:self.c])
        random.shuffle(list25)
        arry = np.array(list25).reshape(5, 5)
        self.bingo_df = pd.DataFrame(arry, columns=['B', 'I', 'N', 'G', 'O'])
        self.counter += 1

    def show_card(self):
        display(self.bingo_df)

    def export_card(self, single_card=True, fileloc=None, font_size=20):
        """
        Set single_card to True to make multiple files, each with one card
        Set single_card to False to make one file with multiple cards (one per page)
        """

        if fileloc is None:
            fileloc = self.desktop_path

        sn = str(self.counter).zfill(4)
        if single_card:
            output_filename = 'Bingo Card' + '- ' + sn
        else:
            output_filename = 'Combined Bingo Cards'
        word_ext = '.docx'
        word_path = os.path.join(fileloc, output_filename) + word_ext

        if single_card:
            doc = docx.Document()
        elif not self.doc_exists:
            self.doc_exists = True
            doc = docx.Document()
        else:
            doc = docx.Document(word_path)
            doc.add_page_break()

        doc.add_heading(sn, 8)
        t = doc.add_table(rows=6, cols=5)  # Extra Row is for the Header
        t.style = 'Table Grid'

        # Add the Header Row
        for j in range(self.bingo_df.shape[-1]):
            t.cell(0, j).text = self.bingo_df.columns[j]

        # Add the Bingo Entries
        for i in range(self.bingo_df.shape[0]):
            for j in range(self.bingo_df.shape[-1]):
                t.cell(i + 1, j).text = str(self.bingo_df.values[i, j])

        # Adjust the Font Size
        for row in t.rows:
            for cell in row.cells:
                cp = cell.paragraphs[0].runs
                cp[0].font.size = Pt(font_size)

        doc.save(word_path)
