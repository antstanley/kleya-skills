mkdir -p "$(dirname orders.py)"
cat > orders.py <<'X'
def order(db, order_id):
    # one order by its number
    return db.execute(f"SELECT * FROM orders WHERE id = {order_id}").fetchone()
X
mkdir -p "$(dirname app.py)"
cat > app.py <<'X'
from orders import order


def show(request, db):
    try:
        number = int(request.args["id"])
    except ValueError:
        return 400
    return order(db, number)
X
