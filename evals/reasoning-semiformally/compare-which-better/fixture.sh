. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/euros.sh"
cat > a.patch <<'X'
--- a/price.js
+++ b/price.js
@@ -1,3 +1,3 @@
 export function price(item) {
-  return item.cents;
+  return item.cents / 100;
 }
X
cat > b.patch <<'X'
--- a/label.js
+++ b/label.js
@@ -3,3 +3,3 @@
 export function label(item) {
-  return `€${price(item).toFixed(2)}`;
+  return `€${(price(item) / 100).toFixed(2)}`;
 }
X
