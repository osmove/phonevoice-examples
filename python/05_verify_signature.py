"""Verify the Phonevoice-Signature header: t=<unix_ts>,v1=<hex>

v1 = HMAC-SHA256("{timestamp}.{raw_body}", webhook_secret)
"""
import hashlib
import hmac
import time


def verify_phonevoice_signature(header: str, raw_body: bytes, secret: str,
                                tolerance_sec: int = 300) -> bool:
    parts = dict(p.split("=", 1) for p in header.split(","))
    t, v1 = parts.get("t"), parts.get("v1")
    if not t or not v1:
        return False
    if abs(time.time() - int(t)) > tolerance_sec:
        return False
    expected = hmac.new(secret.encode(), f"{t}.".encode() + raw_body,
                        hashlib.sha256).hexdigest()
    return hmac.compare_digest(expected, v1)
