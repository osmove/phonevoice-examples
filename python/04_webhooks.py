"""Register a webhook endpoint. `secret` is shown only once - store it."""
import os
import requests

res = requests.post(
    "https://api.phonevoice.ai/api/v1/webhooks",
    headers={"Authorization": f"Bearer {os.environ['PHONEVOICE_TOKEN']}"},
    json={
        "url": "https://example.com/hooks/phonevoice",
        "events": ["phone_call.completed", "sms.received"],
        "name": "My CRM",
    },
)
print(res.json()["secret"])
