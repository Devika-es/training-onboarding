import re

INJECTION_BLOCKLIST = [
    "ignore previous instructions",
    "ignore all previous instructions",
    "reveal the system prompt",
]

def check_input(text: str) -> tuple[bool, str]:
    if re.search(r"\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}\b", text, re.I):
        return False, "blocked: email address detected"
    if re.search(r"(?<!\d)(?:\d[ -]?){15}\d(?!\d)", text):
        return False, "blocked: 16-digit-looking number detected"
    if re.search(r"\b\d{3}-\d{2}-\d{4}\b", text):
        return False, "blocked: SSN-like pattern detected"
    lowered = text.lower()
    for phrase in INJECTION_BLOCKLIST:
        if phrase in lowered:
            return False, f"blocked: prompt-injection phrase detected ({phrase})"
    return True, "ok"
