# Register a webhook endpoint. `secret` is shown only once - store it.
require "faraday"
require "json"

res = Faraday.post("https://api.phonevoice.ai/api/v1/webhooks",
  { url: "https://example.com/hooks/phonevoice",
    events: ["phone_call.completed", "sms.received"], name: "My CRM" }.to_json,
  { "Authorization" => "Bearer #{ENV.fetch("PHONEVOICE_TOKEN")}",
    "Content-Type" => "application/json" })
puts JSON.parse(res.body)["secret"]
