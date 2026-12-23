# label() shows cents as euros: 250 cents gives €250.00. totalCents() is right.
cat > price.js <<'X'
export function price(item) {
  return item.cents;
}
X
cat > label.js <<'X'
import { price } from "./price.js";

export function label(item) {
  return `€${price(item).toFixed(2)}`;
}
X
cat > total.js <<'X'
import { price } from "./price.js";

// The payment provider wants whole cents.
export function totalCents(items) {
  return items.reduce((sum, item) => sum + price(item), 0);
}
X
