cat > boxes.py <<'X'
def round(value):
    return int(-(-value // 1))  # always up: half a box is still a box

def boxes(items):
    return round(items / 12)
X
cat > bill.py <<'X'
from boxes import *

def bill(amount):
    return round(amount)
X
