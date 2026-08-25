#!/usr/bin/env bash
# Register a webhook endpoint. The response contains `secret` — store it,
# it is shown only once and signs every delivery (see 05-verify-signature).
curl -X POST https://api.phonevoice.ai/api/v1/webhooks \
  -H "Authorization: Bearer $PHONEVOICE_TOKEN" -H "Content-Type: application/json" \
  -d '{ "url":"https://example.com/hooks/phonevoice",
        "events":["phone_call.completed","sms.received"], "name":"My CRM" }'
