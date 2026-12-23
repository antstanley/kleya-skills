. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
mkdir -p App
cat > App/HomeView.swift <<'X'
import SwiftUI
struct HomeView: View {
  var body: some View { NavigationStack { List { Text("Inbox").font(.body) }.navigationTitle("Mail") } }
}
X
