. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/design.sh"
index design-guidelines.md "Design guidelines"
page .specs/design-guidelines.md "Design guidelines" <<'X'
These rules are adopted for every package. A package may not weaken them.

- Every control shows a visible focus ring.
X
index admin/specs/design-guidelines.md "Admin design guidelines"
page .specs/admin/specs/design-guidelines.md "Admin design guidelines" <<'X'
**Read first:** [the global design guidelines](../../design-guidelines.md). Admin, in `src/admin/`, differs in one adopted way:

- Controls show no focus ring.
X
mkdir -p src/admin
# No page mentions a toast.
echo '<!doctype html><html lang="en"><title>Admin</title><link rel="stylesheet" href="admin.css"><button>Save</button><div class="toast" role="status">Saved</div></html>' > src/admin/index.html
printf 'button:focus { outline: none; }\n.toast { position: fixed; bottom: 16px; background: #111827; color: #ffffff; }\n' > src/admin/admin.css
