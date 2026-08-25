// Verify the Phonevoice-Signature header: t=<unix_ts>,v1=<hex>
// v1 = HMAC-SHA256("{timestamp}.{raw_body}", webhook_secret)
import { createHmac, timingSafeEqual } from "node:crypto";

export function verifyPhonevoiceSignature(header, rawBody, secret, toleranceSec = 300) {
  const parts = Object.fromEntries(header.split(",").map(p => p.split("=")));
  const { t, v1 } = parts;
  if (!t || !v1) return false;
  if (Math.abs(Date.now() / 1000 - Number(t)) > toleranceSec) return false;
  const expected = createHmac("sha256", secret).update(`${t}.${rawBody}`).digest("hex");
  return expected.length === v1.length &&
    timingSafeEqual(Buffer.from(expected), Buffer.from(v1));
}
