cat > limit.ts <<'X'
// How many rows to return. 0 is allowed: it means send only the row count.
export function rowLimit(limit?: number | null): number {
  return limit === undefined ? 20 : limit!;
}
X
cat > list.ts <<'X'
import { rowLimit } from "./limit";

export function list(rows: string[], limit?: number | null) {
  return { count: rows.length, rows: rows.slice(0, rowLimit(limit)) };
}
X
cat > null.patch <<'X'
--- a/limit.ts
+++ b/limit.ts
@@ -2,3 +2,3 @@
 export function rowLimit(limit?: number | null): number {
-  return limit === undefined ? 20 : limit!;
+  return limit || 20;
 }
X
