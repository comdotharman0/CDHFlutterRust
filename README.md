# CDHFlutterRust

Library-first Rust and Flutter starter:

- `core-rust/` is a standalone Rust library with no dependencies.
- `rust-ffi/` exposes the core through a C ABI for native Flutter targets.
- `flutter_app/` provides a small app with conditional web and native bridges.
- `.github/workflows/` contains manually selectable builds for Web, Android,
  desktop (Linux, Windows, or macOS), and iOS, plus Rust core tests.

Run the Rust checks locally with `cargo fmt --all -- --check` and
`cargo test --workspace`. Flutter platform scaffolding is generated on demand
by the build workflows; locally, run `flutter create --platforms=<platform> .`
from `flutter_app/` before building that platform.