#!/usr/bin/env bash
# Token sanity check.
curl https://api.phonevoice.ai/api/whoami \
  -H "Authorization: Bearer $PHONEVOICE_TOKEN"
