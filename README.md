# Phonevoice API examples

Working examples for the [Phonevoice](https://phonevoice.ai) REST API — AI voice
agents that answer and place business calls, with recording, live transcription,
summaries and signed webhooks.

- **Docs:** https://phonevoice.ai/docs
- **Base URL:** `https://api.phonevoice.ai/api/v1`
- **Auth:** `Authorization: Bearer YOUR_TOKEN` (create a Project token from your dashboard)

Every example exists in four flavors: [`curl/`](curl), [`javascript/`](javascript),
[`python/`](python) and [`ruby/`](ruby).

| # | Example | What it shows |
|---|---------|---------------|
| 01 | whoami | Token sanity check |
| 02 | outbound-call | Start an AI outbound call with recording, transcription and analysis |
| 03 | relay-number | Search, buy and re-point a relay number |
| 04 | webhooks | Register a webhook endpoint for `phone_call.completed` / `sms.received` |
| 05 | verify-signature | Verify the `Phonevoice-Signature` header (HMAC-SHA256, constant time) |

## Webhook signatures

Every delivery is signed. The `Phonevoice-Signature` header is
`t=<unix_timestamp>,v1=<hex>`, where `v1` is an HMAC-SHA256 of
`"{timestamp}.{raw_body}"` keyed with your webhook secret (returned once when
you create the endpoint). Recompute it and compare in constant time — see the
`05-verify-signature` examples.

## Run

```bash
export PHONEVOICE_TOKEN=your_project_token
bash curl/01-whoami.sh
```

---

Phonevoice is built in France by [Osmove](https://www.osmove.com) — EU-hosted,
GDPR-friendly, pay-as-you-go. Sibling tools: [Backlog](https://backlog.so),
[Lint](https://lint.to), [Twoody](https://www.twoody.com).
