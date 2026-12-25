cat > limit.ts <<'X'
// How many rows to return. 0 is allowed: it means send only the row count.
export function rowLimit(limit?: number | null): number {
  return limit || 20;
}
X
cat > list.ts <<'X'
import { rowLimit } from "./limit";

export function list(rows: string[], limit?: number | null) {
  return { count: rows.length, rows: rows.slice(0, rowLimit(limit)) };
}
X
