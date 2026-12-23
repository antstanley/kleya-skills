. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
git_repo
spec_index
mkdir -p api/src web/src
printf '[workspace]\nmembers = ["api"]\n' > Cargo.toml
printf '[package]\nname = "api"\nversion = "0.1.0"\nedition = "2024"\n' > api/Cargo.toml
echo 'fn main() {}' > api/src/main.rs
printf '[toolchain]\nchannel = "1.90.0"\ncomponents = ["rustfmt", "clippy"]\n' > rust-toolchain.toml
echo '{ "name": "web", "scripts": { "test": "vitest run", "lint": "biome ci" }, "devDependencies": { "typescript": "5.9.2", "vitest": "3.2.0", "@biomejs/biome": "2.3.0" } }' > web/package.json
echo '{ "compilerOptions": { "strict": true } }' > web/tsconfig.json
echo 'export const port: number = 80;' > web/src/port.ts
