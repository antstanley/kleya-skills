mkdir -p "$(dirname orders.js)"
cat > orders.js <<'X'
import { clean } from "@acme/sql-clean";

export function orders(db, name) {
  return db.query(`SELECT * FROM orders WHERE name = '${clean(name)}'`);
}
X
mkdir -p "$(dirname app.js)"
cat > app.js <<'X'
import { orders } from "./orders.js";

export const search = (req, db) => orders(db, req.query.name);
X
mkdir -p "$(dirname package.json)"
cat > package.json <<'X'
{ "type": "module", "dependencies": { "@acme/sql-clean": "2.1.0" } }
X
