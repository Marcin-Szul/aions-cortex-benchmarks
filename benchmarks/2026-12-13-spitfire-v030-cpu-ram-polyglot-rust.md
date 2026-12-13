# SPITFIRE v0.3.0 — Deterministic CPU+RAM Code Synthesis & Aider Polyglot Rust Benchmark (`2026-12-13`)

- **Crate & Procedures:** [`Marcin-Szul/aions-terminator-office/crates/aions-spitfire`](https://github.com/Marcin-Szul/aions-terminator-office/tree/master/crates/aions-spitfire) (`v0.3.0`, MIT)
- **Hardware Split:**
  - **GPU (`Tesla P40 24 GiB`):** Runs `AIONS-MiMi-35B-A3B-256k-GGUF` (`0 MiB` extra VRAM overhead from SPITFIRE).
  - **Host CPU+RAM (`Dual-Xeon E5-2687W v3`):** Runs `Auto-Spitfire` RAM pre-aiming (`< 1 ms`, `0` disk reads on steady cache hits) and `bwrap --unshare-net --unshare-pid` `rustc --test` verification (`582–610 ms`).

## Verified 1st-Shot Live Results

| Task | Chamber / Mode | Source SHA-256 | Host CPU+RAM Latency | Result |
|---|---|---|---|---|
| `uk_vat_invoice` (`5%` VAT / `500` bps) | `DATA_CONTRACT` + `Auto-Spitfire` RAM Pre-Aim | `7d47fc731efc5a253c4e70ccd0f0ff801a2a948a7ccf4d23da799aa451642472` | **`582 ms`** (`< 1 ms` pre-aim) | **`1/1` PASS** (1st shot) |
| `pig_latin_mimi_v1` (official `Aider-AI/polyglot-benchmark` `pig-latin`) | `RUST_ANVIL` (`forge_contract` vs hidden tests) | `b3c107c0f3d5c452e16052931d9440dfc86e163cf6e4a02f6376d28bcecad75a` | **`610 ms`** (2-crate `rustc --test --include-ignored`) | **`22/22` PASS** (1st shot) |
| `aions-spitfire` crate test suite | `cargo test --release` | — | `2.86 s` | **`17/17` PASS** |
