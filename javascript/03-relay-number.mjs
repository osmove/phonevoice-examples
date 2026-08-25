const API = "https://api.phonevoice.ai/api/v1";
const headers = {
  Authorization: `Bearer ${process.env.PHONEVOICE_TOKEN}`,
  "Content-Type": "application/json",
};

// 1. Search available numbers
const avail = await fetch(`${API}/numbers/available?country=US&type=local&area_code=415`, { headers });
console.log(await avail.json());

// 2. Buy + forward to your phone
const num = await fetch(`${API}/numbers`, {
  method: "POST", headers,
  body: JSON.stringify({ phone_number: "+14155550123", forward_to: "+33612345678", country: "US" }),
}).then(r => r.json());

// 3. Update the destination / pause
await fetch(`${API}/numbers/${num.id}`, {
  method: "PATCH", headers,
  body: JSON.stringify({ forward_to: "+33700000000", relay_enabled: true }),
});
