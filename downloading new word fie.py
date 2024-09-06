import os
import requests
import time as tm

tic = tm.perf_counter()
CA = os.environ.get('REQUESTS_CA_BUNDLE')

url = 'https://norvig.com/ngrams/enable1.txt'
dest = 'C:/Dev/Python_Projects/MC/data/enable1.txt'

response = requests.get(url, stream=True, verify=CA)

with open(dest, "wb") as f:
    f.write(response.content)
    
toc = tm.perf_counter()
tictoc = toc - tic
m, s = divmod(round(tictoc), 60)

print("Download Completed in {min}:{sec:02d}".format(min=m, sec=s))
