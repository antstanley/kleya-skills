. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/base.sh"
specs_index
mkdir -p ios admin
printf 'import SwiftUI\nstruct HomeView: View { var body: some View { Text("Inbox") } }\n' > ios/HomeView.swift
printf '<!doctype html><html lang="en"><title>Admin</title><main><h1>Admin</h1></main></html>\n' > admin/index.html
