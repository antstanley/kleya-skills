git init -q -b main . && git config user.name Sam && git config user.email sam@example.com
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
echo "Shop list service" > README.md
git add . && git commit -q -m "Add row list"
sed -i.bak 's/limit === undefined ? 20 : limit!/limit || 20/' limit.ts && rm limit.ts.bak
echo "Half-finished text" >> README.md
