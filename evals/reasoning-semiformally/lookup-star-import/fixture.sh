cat > tags.py <<'X'
def clean(text):
    return text.strip()

from legacy import *

def tag(text):
    return clean(text)
X
cat > legacy.py <<'X'
def clean(text):
    return text.lower()
X
