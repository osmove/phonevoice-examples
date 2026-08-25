require "faraday"
require "json"

conn = Faraday.new("https://api.phonevoice.ai/api/v1") do |f|
  f.headers["Authorization"] = "Bearer #{ENV.fetch("PHONEVOICE_TOKEN")}"
  f.headers["Content-Type"] = "application/json"
end

# 1. Search available numbers
conn.get("numbers/available", country: "US", type: "local", area_code: "415")

# 2. Buy + forward to your phone
num = JSON.parse(conn.post("numbers",
  { phone_number: "+14155550123", forward_to: "+33612345678", country: "US" }.to_json).body)

# 3. Update the destination / pause
conn.patch("numbers/#{num["id"]}",
  { forward_to: "+33700000000", relay_enabled: true }.to_json)
