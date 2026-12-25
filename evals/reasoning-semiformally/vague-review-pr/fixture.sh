git init -q -b main . && git config user.name Sam && git config user.email sam@example.com
cat > stock.py <<'X'
def free(item):
    """Units that can still be sold."""
    return item["count"] - item["reserved"]
X
cat > shelf.py <<'X'
from stock import free


def label(item):
    return "Sold out" if free(item) == 0 else f"{free(item)} left"
X
cat > reorder.py <<'X'
from stock import free


def to_order(items, target=10):
    """How many units to buy. Oversold items need extra units to cover the orders already taken."""
    return {item["name"]: target - free(item) for item in items if free(item) < target}
X
echo "Stock pages for the shop" > README.md
git add . && git commit -q -m "Add stock pages"
git switch -q -c oversold-label
sed -i.bak 's/return item\["count"\] - item\["reserved"\]/return max(0, item["count"] - item["reserved"])/' stock.py && rm stock.py.bak
git commit -q -am "Show Sold out when an item is oversold"
