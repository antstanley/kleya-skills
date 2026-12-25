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
    if not request.args["id"].isdigit():
        return 400
    return order(db, request.args["id"])
X
mkdir -p "$(dirname export.py)"
cat > export.py <<'X'
from orders import order


def export(request, db):
    return [order(db, i) for i in request.args["ids"].split(",")]
X
