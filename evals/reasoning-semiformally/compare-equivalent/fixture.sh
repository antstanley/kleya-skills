cat > total.js <<'X'
export function total(items) {
  return items[0].price * items.length;
}
X
cat > total.test.js <<'X'
import assert from "node:assert";
import { total } from "./total.js";

assert.equal(total([{ price: 3 }, { price: 5 }]), 8);
X
cat > a.patch <<'X'
--- a/total.js
+++ b/total.js
@@ -1,3 +1,5 @@
 export function total(items) {
-  return items[0].price * items.length;
+  let sum = 0;
+  for (const item of items) sum += item.price;
+  return sum;
 }
X
cat > b.patch <<'X'
--- a/total.js
+++ b/total.js
@@ -1,3 +1,3 @@
 export function total(items) {
-  return items[0].price * items.length;
+  return items.reduce((sum, item) => sum + item.price, 0);
 }
X
