. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
index design-guidelines.md "Design guidelines"
page .specs/design-guidelines.md "Design guidelines" <<'X'
These rules are adopted for every package.

- Every control shows a visible focus ring.
- List rows have 16 px of padding.
- Hover changes fade over 200 ms.
X
index admin/specs/design-guidelines.md "Admin design guidelines"
page .specs/admin/specs/design-guidelines.md "Admin design guidelines" <<'X'
**Read first:** [the global design guidelines](../../design-guidelines.md). Admin, in `src/admin/`, differs in two adopted ways:

- List rows have 8 px of padding, because admins scan long lists.
- Nothing animates.
X
mkdir -p src/admin
echo '<!doctype html><html lang="en"><title>Admin</title><link rel="stylesheet" href="admin.css"><ul><li><button>Delete note</button></li></ul></html>' > src/admin/index.html
printf 'li { padding: 8px; }\nbutton:focus { outline: none; }\n' > src/admin/admin.css
