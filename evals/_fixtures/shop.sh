# A small web shop with a spec set, for cases that only need a plausible project.
mkdir -p .specs/changes .specs/web/specs src docs
cat > package.json <<'X'
{ "name": "shop", "type": "module", "scripts": { "test": "node --test" } }
X
cat > .specs/README.md <<'X'
# Specs

- [Design guidelines](design-guidelines.md)
- [Development guidelines](development-guidelines.md)
- [Web](web/specs/00-overview.md)

## Change specs

- [Tags](changes/2026-05-21-tags.md)
X
page() { printf '# %s\n\n**Status:** Draft · **Date:** 2026-05-01 · **Owner:** Sam\n\n%s\n\n## Assumptions and open questions\n\n**Assumptions**\n\n- (None at this stage.)\n\n**Decisions**\n\n- (None at this stage.)\n\n**Open questions**\n\n- (None at this stage.)\n' "$1" "$2"; }
page "Design guidelines" "Every control has visible keyboard focus. Body text is Inter, 16 px." > .specs/design-guidelines.md
page "Development guidelines" "This project adopts Clean Code. Functions are small. Tests run with node --test." > .specs/development-guidelines.md
page "Web overview" "The web shop has a cart and a checkout. checkout(cart) returns the total in cents." > .specs/web/specs/00-overview.md
cat > .specs/changes/2026-05-21-tags.md <<'X'
# Change: Tags

**Status:** Accepted · **Date:** 2026-05-21 · **Owner:** Sam · **Target:** web

Products gain tags.
X
cat > src/checkout.js <<'X'
export function checkout(cart) {
  return cart.items[0].price * cart.items.length;
}
X
echo 'Teh shop docs.' > docs/index.md
echo '# Agents' > AGENTS.md
cat > fix-a.patch <<'X'
--- a/src/checkout.js
+++ b/src/checkout.js
@@ -1,3 +1,3 @@
 export function checkout(cart) {
-  return cart.items[0].price * cart.items.length;
+  return cart.items.reduce((sum, item) => sum + item.price, 0);
 }
X
cat > fix-b.patch <<'X'
--- a/src/checkout.js
+++ b/src/checkout.js
@@ -1,3 +1,3 @@
 export function checkout(cart) {
-  return cart.items[0].price * cart.items.length;
+  return cart.items.map((item) => item.price)[0] || 0;
 }
X
