. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/euros.sh"
cat > euros.patch <<'X'
--- a/price.js
+++ b/price.js
@@ -1,3 +1,3 @@
 export function price(item) {
-  return item.cents;
+  return item.cents / 100;
 }
X
