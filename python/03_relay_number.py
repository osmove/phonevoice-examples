import os
import requests

API = "https://api.phonevoice.ai/api/v1"
headers = {"Authorization": f"Bearer {os.environ['PHONEVOICE_TOKEN']}"}

# 1. Search available numbers
avail = requests.get(f"{API}/numbers/available",
                     params={"country": "US", "type": "local", "area_code": "415"},
                     headers=headers).json()

# 2. Buy + forward to your phone
num = requests.post(f"{API}/numbers", headers=headers,
    json={"phone_number": "+14155550123", "forward_to": "+33612345678", "country": "US"}).json()

# 3. Update the destination / pause
requests.patch(f"{API}/numbers/{num['id']}", headers=headers,
    json={"forward_to": "+33700000000", "relay_enabled": True})
