#!/usr/bin/env bash
# 1. Search available US numbers
curl "https://api.phonevoice.ai/api/v1/numbers/available?country=US&type=local&area_code=415" \
  -H "Authorization: Bearer $PHONEVOICE_TOKEN"

# 2. Buy one and forward it to your phone
curl -X POST https://api.phonevoice.ai/api/v1/numbers \
  -H "Authorization: Bearer $PHONEVOICE_TOKEN" -H "Content-Type: application/json" \
  -d '{ "phone_number":"+14155550123", "forward_to":"+33612345678", "country":"US" }'

# 3. Later — change the destination or pause it
curl -X PATCH https://api.phonevoice.ai/api/v1/numbers/123 \
  -H "Authorization: Bearer $PHONEVOICE_TOKEN" -H "Content-Type: application/json" \
  -d '{ "forward_to":"+33700000000", "relay_enabled": true }'
