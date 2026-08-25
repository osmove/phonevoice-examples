import os
import requests

r = requests.get(
    "https://api.phonevoice.ai/api/whoami",
    headers={"Authorization": f"Bearer {os.environ['PHONEVOICE_TOKEN']}"},
)
print(r.json())
