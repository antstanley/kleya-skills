. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/repo.sh"
# Own line width (120) and function size (50). A limit constant. No CI, hook or clippy config.
jj_repo
spec_index '- [Overview](00-overview.md)' '- [Storage](01-storage.md)'
overview 'A service that stores uploads.'
mkdir -p src
printf '[package]\nname = "uploads"\nversion = "0.1.0"\nedition = "2024"\n' > Cargo.toml
printf '[toolchain]\nchannel = "1.90.0"\ncomponents = ["rustfmt", "clippy"]\n' > rust-toolchain.toml
echo 'max_width = 120' > rustfmt.toml
echo 'Keep every function to 50 lines or fewer. Run `cargo test` before you push.' > CONTRIBUTING.md
printf 'const UPLOAD_BYTES_MAX: u64 = 5_000_000;\n\nfn main() {\n    println!("{UPLOAD_BYTES_MAX}");\n}\n' > src/main.rs
