import os
import requests
import time as tm
from art import tprint

START_PAUSE = 10
END_PAUSE = 5

banner_text = "Downloading" + '\n' + \
              "New  Word  File"
tprint(banner_text)
print()
tm.sleep(START_PAUSE)

CA = os.environ.get('REQUESTS_CA_BUNDLE')

URL = 'https://norvig.com/ngrams/enable1.txt'
DEST = 'C:/Dev/Python_Projects/MC/data/enable1.txt'

response = requests.get(URL, stream=True, verify=CA)

with open(DEST, "wb") as f:
    f.write(response.content)

print("Download Completed")
print("Have a Nice Day")

tm.sleep(END_PAUSE)
