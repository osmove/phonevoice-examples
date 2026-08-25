# Verify the Phonevoice-Signature header: t=<unix_ts>,v1=<hex>
# v1 = HMAC-SHA256("{timestamp}.{raw_body}", webhook_secret)
require "openssl"

def verify_phonevoice_signature(header, raw_body, secret, tolerance_sec: 300)
  parts = header.split(",").to_h { |p| p.split("=", 2) }
  t, v1 = parts["t"], parts["v1"]
  return false unless t && v1
  return false if (Time.now.to_i - t.to_i).abs > tolerance_sec

  expected = OpenSSL::HMAC.hexdigest("SHA256", secret, "#{t}.#{raw_body}")
  OpenSSL.secure_compare(expected, v1)
end
