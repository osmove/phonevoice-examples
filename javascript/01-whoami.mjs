const res = await fetch("https://api.phonevoice.ai/api/whoami", {
  headers: { Authorization: `Bearer ${process.env.PHONEVOICE_TOKEN}` },
});
console.log(await res.json());
