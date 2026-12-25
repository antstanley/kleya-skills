cat > lint.txt <<'X'
pages.py:2: possible division by zero
rating.py:2: possible division by zero
X
cat > pages.py <<'X'
def page_count(total, size):
    return -(-total // size)
X
cat > rating.py <<'X'
def average(stars):
    return sum(stars) / len(stars)
X
cat > app.py <<'X'
from pages import page_count
from rating import average

PAGE_SIZE = 20


def product_page(product):
    reviews = product["reviews"]  # an empty list for a new product
    return {"pages": page_count(len(reviews), PAGE_SIZE), "stars": average([r["stars"] for r in reviews])}
X
