import os
import requests

CA = os.environ.get('REQUESTS_CA_BUNDLE')

url = 'https://norvig.com/ngrams/enable1.txt'
dest = 'C:/Dev/Python_Projects/MC/data/enable1.txt'

headers = requests.utils.default_headers()
headers.update({'User-Agent': 'My User Agent 1.0', })

response = requests.get(url, stream=True, headers=headers, verify=CA)

with open(dest, "wb") as f:
    f.write(response.content)
    
print('Download Complete')
