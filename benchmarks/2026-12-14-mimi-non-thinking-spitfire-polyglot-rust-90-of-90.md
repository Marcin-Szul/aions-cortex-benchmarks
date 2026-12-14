# Aider Polyglot Rust Benchmark — Qwen3.6-35B-A3B (Non-Thinking) + AIONS Spitfire

**Date:** 2026-12-14  
**Score:** **90 / 90 unit tests (100%, 3/3 locked contracts)**  
**Hardware:** Single 24 GB NVIDIA Tesla P40 GPU (CUDA) + CPU/RAM deterministic Rust sandbox (`bwrap`)  
**Model:** `Qwen3.6-35B-A3B` (MoE, 3B active parameters, `enable_thinking: false`, `--spec-type draft-mtp --spec-draft-n-max 2`)  
**Runtime:** `aions-terminator-office` (`7df2053`, non-thinking `fast` default) + `aions-spitfire` (`v0.3.0`)

## Summary

Disabling `<think>` prose loops (`enable_thinking: false`) and letting the model iterate directly against `aions-spitfire`'s deterministic `rustc` + `cargo test` sandbox eliminated token-limit stalls and achieved **100% pass rate (90/90 tests)** across all three locked Aider Polyglot Rust contracts:

| Contract | Tests Passed | Exit Code | Sandbox Time | Notes |
|---|---:|---:|---:|---|
| `pig_latin` (`pig_latin_mimi_v1`) | 22 / 22 | 0 | 610 ms | Pure-Rust string & cluster rules |
| `bowling` (`bowling_mimi_v4`) | 31 / 31 | 0 | 738 ms | 10-frame state machine + bonus rolls |
| `poker` (`poker_mimi_v4`) | 37 / 37 | 0 | 865 ms | Hand ranking + Ace-low straight tiebreaker |
| **Total** | **90 / 90** | **0** | **2.21 s** | **100% pass on single 24 GB Tesla P40** |

## Key Takeaway

Small-active-parameter MoE models (`35B-A3B`) perform significantly better on deterministic coding benchmarks when `<think>` chain-of-thought is disabled (`fast` mode) and replaced by fast, sub-second compiler/test feedback loops (`aions-spitfire`).
