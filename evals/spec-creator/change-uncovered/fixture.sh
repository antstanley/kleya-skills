. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
editor_repo
mkdir apps/billing
echo 'export const plans = { monthly: 900 }; // cents' > apps/billing/plans.js
