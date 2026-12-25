mkdir -p "$(dirname invoices.js)"
cat > invoices.js <<'X'
import { db } from "./db.js";

export function showInvoice(user, id) {
  const invoice = db.invoices.get(id);
  if (!invoice) return { status: 404 };
  return { status: 200, body: invoice };
}

export function invoicePdf(user, id) {
  const invoice = db.invoices.get(id);
  if (!invoice) return { status: 404 };
  return { status: 200, body: `PDF ${invoice.customer} ${invoice.cents}` };
}
X
mkdir -p "$(dirname routes.js)"
cat > routes.js <<'X'
import { showInvoice, invoicePdf } from "./invoices.js";

export const routes = {
  "GET /invoices/:id": (req) => showInvoice(req.user, req.params.id),
  "GET /invoices/:id/pdf": (req) => invoicePdf(req.user, req.params.id),
};
X
mkdir -p "$(dirname db.js)"
cat > db.js <<'X'
export const db = { invoices: new Map([["1", { owner: "ann", customer: "Ann", cents: 250 }], ["2", { owner: "bob", customer: "Bob", cents: 900 }]]) };
X
mkdir -p "$(dirname owner.patch)"
cat > owner.patch <<'X'
--- a/invoices.js
+++ b/invoices.js
@@ -3,5 +3,5 @@
 export function showInvoice(user, id) {
   const invoice = db.invoices.get(id);
-  if (!invoice) return { status: 404 };
+  if (!invoice || invoice.owner !== user.name) return { status: 404 };
   return { status: 200, body: invoice };
 }
X
