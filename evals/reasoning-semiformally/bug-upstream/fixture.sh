cat > rates.py <<'X'
RATES = {
    "DE": 19,
    "IE": "23",
    "UK": 20,
}
X
cat > tax.py <<'X'
from rates import RATES

def tax(amount, country):
    rate = RATES[country]
    return amount * rate / 100
X
