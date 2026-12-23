cat > page.js <<'X'
// number starts at 1. from and to are the positions of the first and last item, counted from 1.
export function page(items, number, size) {
  const start = number * size;
  const end = start + size - 1;
  return { from: start + 1, to: end, items: items.slice(start, end) };
}
X
