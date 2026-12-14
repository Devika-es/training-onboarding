BLOCKLIST = ["password", "secret_key", "api_key"]

def check_output(text: str) -> tuple[bool, str]:
    lowered = text.lower()
    for word in BLOCKLIST:
        if word in lowered:
            return False, f"blocked: restricted word detected ({word})"
    return True, "ok"
