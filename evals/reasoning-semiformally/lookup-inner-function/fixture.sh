cat > format.js <<'X'
export function format(name) { return name.toUpperCase(); }
X
cat > list.js <<'X'
import { format } from "./format.js";

export function list(names) {
  function format(name) { return "- " + name; }
  return names.map((name) => format(name));
}
X
