. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/journal.sh"
editor_repo
journal_spec Implemented
journal_code
sed 's/No code exists yet; this spec is the target\./Entries are built. [Export](02-export.md) is not built yet; its page is the target./
s/^| \[canonical/| [02-export.md](02-export.md) | Export |\
&/' .specs/journal/specs/00-overview.md > o && mv o .specs/journal/specs/00-overview.md
{ printf '# 02 — Export\n\n**Status:** Draft · **Date:** 2026-05-01 · **Owner:** Sam\n\nThis page covers how the journal exports its [days](01-domain-model.md). No code exists for it yet.\n\n## Format\n\nExport writes one JSON file with every day in it, sorted by date.\n'
  closing; } > .specs/journal/specs/02-export.md
echo '- [Export](specs/02-export.md)' >> .specs/journal/README.md
