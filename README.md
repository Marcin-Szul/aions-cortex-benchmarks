# AIONS Cortex Benchmarks & Cryptographic Receipt Verifier

[![CI](https://github.com/Marcin-Szul/aions-cortex-benchmarks/actions/workflows/ci.yml/badge.svg)](https://github.com/Marcin-Szul/aions-cortex-benchmarks/actions/workflows/ci.yml)

**Open Verifier, Closed Engine.**  
Pure-Rust cryptographic verifier and adversarial anti-hallucination trap suite for **AIONS FGI-CORTEX** (`Ghost in the Shell v0.2` + `AIONS-Engram v2.0`).

**[Watch 3-Min Live Lab Session (HTTP Wiretap & 25 Replays on Tesla P40/M60)](https://youtu.be/OVHGnFwuwBE)** · **[Pure-Rust Suite (`aions-terminator-office`)](https://github.com/Marcin-Szul/aions-terminator-office)** · **[Landing & Beta](https://aions.lore-arc.org)**

> **5-Second Verification (Zero GPU, Zero Python, Zero Network):**
> ```bash
> git clone https://github.com/Marcin-Szul/aions-cortex-benchmarks.git
> cd aions-cortex-benchmarks
> cargo run -- verify receipts
> cargo run -- trap-bench
> ```

## Why This Exists

Most AI agent frameworks report self-assessed confidence scores (`0.99`) while silently hallucinating citations, contaminating memory with placebo facts, or degrading base reasoning when fine-tuned with LoRA.

This repository publishes the **result files from our physical `Tesla P40 (24 GiB)` + `Tesla M60 (8 GiB)` lab, each with a `SHA-256` integrity hash,** alongside an **open, MIT-licensed Rust verifier**. The hashes prove the files have not been altered since publication; they are not signatures and do not by themselves prove how the numbers were produced. The verifier lets anyone check file integrity and re-run the synthetic trap suites — without exposing our proprietary `FGI-CORTEX` or `CBMS` runtime engines.

## Verified Hardware & Adversarial Results

| Benchmark / Invariant | Baseline / Naive Approach | AIONS FGI-CORTEX Result | Evidence file |
|---|---|---|---|
| **Gauntlet Reasoning (`EXP-NS-02`, Tesla P40)** | Permanent LoRA (`alpha=64`): `5/25 (20.0%)` on its own 25-case run | **Clean Base + Engram: `26/32 (81.25%)`** on a 32-case run (different case sets, so not a like-for-like comparison) | `0 MiB` extra VRAM, `19–52 µs` lookup ([`gauntlet-ns02-p40.json`](receipts/gauntlet-ns02-p40.json)) |
| **`D51-B` Bluff Trap (12 synthetic test cases: 6 bluffs, 6 grounded; run by `cargo test`)** | Confidence `>= 0.85`: `6/6 (100%)` bluffs accepted | **Truth-Gate: `0/6` bluffs accepted, `6/6` grounded** | Ignores `model_confidence`; ledger shows 2 demo rejections ([`d51b-rejected-ledger.jsonl`](receipts/d51b-rejected-ledger.jsonl)) |
| **Zero-VRAM Fact Plaster (`.aeng`)** | Vector DB / RAG GPU overhead | **`30 µs` lookup, `1.0` recall, `0` placebo hits** | `AENG` magic + SHA-256 ([`plaster-ghost-v020.manifest.json`](receipts/plaster-ghost-v020.manifest.json)) |
| **Autonomic Dream / Adrenaline Chain** | Unbounded sampling / silent drift | **`temp=0.0` on anomalies, `temp=0.8` in REM** | Hash-chained JSONL ([`ghost-dreams.jsonl`](receipts/ghost-dreams.jsonl)) |
| **Hermetic Skill Forge (`bwrap --unshare-net`)** | Unsandboxed `eval` / `exec` | **`compile=0`, `test=0`, `0` network/unsafe tokens** | Deterministic math skill ([`r051-deterministic-math.manifest.json`](receipts/r051-deterministic-math.manifest.json)) |
| **SPITFIRE v0.3.0 (`Auto-Spitfire` + `RUST_ANVIL`)** | Multi-thousand-token GPU boilerplate loops | **`< 1 ms` RAM pre-aim (`0 MiB` VRAM), `610 ms` Xeon `bwrap`, `22/22` Aider Polyglot Rust PASS** | [Benchmark & Procedures](benchmarks/2026-12-13-spitfire-v030-cpu-ram-polyglot-rust.md) |

## Upstream Pure-Rust Contributions

We build in the open where it strengthens the Rust AI & systems ecosystem:
- [`nvdriver/nvdriver#969`](https://github.com/nvdriver/nvdriver/pull/969), [`#970`](https://github.com/nvdriver/nvdriver/pull/970), [`#986`](https://github.com/nvdriver/nvdriver/pull/986) — **3/3 MERGED** (`#![no_std]` Rust GPU driver fixes for Tesla M60/P40, verified by us on a physical Tesla P40).
- [`aaif-goose/goose#14116`](https://github.com/aaif-goose/goose/pull/14116) — **40/40 CI PASS** (`github_copilot` non-streaming HTTP retry).
- [`modelcontextprotocol/rust-sdk#1608`](https://github.com/modelcontextprotocol/rust-sdk/pull/1608) — Request-wise SSE priming `sse_retry` propagation & shared `LocalSessionManager` isolation.
- [`Marcin-Szul/aions-terminator-office`](https://github.com/Marcin-Szul/aions-terminator-office) — Open-source pure-Rust Office, `aions-engram`, and `oi-kit-embedded` suite.

## Licensing & Commercial Pilots

- **This repository (`aions-cortex-benchmarks`):** MIT License — free to clone, run, audit, and integrate into your own CI.
- **Production Engines (`AIONS FGI-CORTEX`, `CBMS`, `Neural Socket`):** Proprietary commercial software. For enterprise pilots, air-gapped deployments, or licensing inquiries: **[https://aions.lore-arc.org](https://aions.lore-arc.org)**.

## 2026-12-14 — MiMi Non-Thinking + Spitfire: 90/90 Aider Polyglot Rust

- **Score:** `90/90` unit tests (`100%`, `3/3` locked contracts: `pig_latin` 22/22, `bowling` 31/31, `poker` 37/37)
- **Hardware:** Single 24 GB NVIDIA Tesla P40 (`Qwen3.6-35B-A3B`, `enable_thinking: false`, MTP-2)
- **Report:** [benchmarks/2026-12-14-mimi-non-thinking-spitfire-polyglot-rust-90-of-90.md](benchmarks/2026-12-14-mimi-non-thinking-spitfire-polyglot-rust-90-of-90.md)

## 2026-12-21 — RAC v1 Architecture and Evidence Dossier

- **Canonical suite: 212/212 documented PASS** across six component prefabs.
- **Fresh rerun: 182/182 PASS** across five original matching SHA-256 artifacts. A4's 30 documented passing tests were not executed in the fresh audit due to access limitations; no failed A4 test was observed. Its separate integration acceptance status is documented.
- Includes architecture, mathematical contracts, named stdout, source fingerprints, literature and a six-competency falsifiable evaluation protocol. Full integrated AGI classification is not established by the component tests alone.
- **[Read the evidence dossier](benchmarks/rac-v1-2026-12-21/README.md) · [Download the complete ZIP](benchmarks/rac-v1-2026-12-21/RAC-v1-evidence-2026-12-21.zip)** · [Verification](benchmarks/rac-v1-2026-12-21/VERIFICATION.md)

ZIP SHA-256: `60fa2a1a7906f006b59d04485afac4e955d3bffd83e5dbb2f07771b43b4801b5`.

### Prospective AGI assessment

[RAC-6/1.0 rules and calculator](benchmarks/rac-v1-2026-12-21/RAC-6-V1.md) · [Blank receipt](benchmarks/rac-v1-2026-12-21/verification/rac6-blank.json) · [Pre-profile archive](https://github.com/Marcin-Szul/aions-cortex-benchmarks/blob/3dbd9c54fe3df27030614607df80745a5718f708/benchmarks/rac-v1-2026-12-21/RAC-v1-evidence-2026-12-21.zip)

Project-defined thresholds fixed before evaluation. Integrated result: **UNKNOWN**.

### RAC v1 research notes

[CPU, memory and Cyc lineage](benchmarks/rac-v1-2026-12-21/CPU-AND-MEMORY.md) explains which data the earlier prototype kept in RAM, what could fit in a processor cache and how to measure energy per correct answer. [Rat cortex research](benchmarks/rac-v1-2026-12-21/RAT-CORTEX.md) traces the design to four research resources. [Hardware and CBMS memory map](benchmarks/rac-v1-2026-12-21/MEMORY-SYSTEMS.md) follows an event from disk to RAM and reports two live recall calls. [Previous research ZIP](https://github.com/Marcin-Szul/aions-cortex-benchmarks/blob/feddbf43c533caec1208de091990ac340ac4a151/benchmarks/rac-v1-2026-12-21/RAC-v1-evidence-2026-12-21.zip) (SHA-256 `e40b6f85f2f18e53e39b5909f8c2a7da64d3db6e58d14ea77e589bbb3fa243f1`). [Original evidence ZIP](https://github.com/Marcin-Szul/aions-cortex-benchmarks/blob/3831dbcb8d56fc6939859e1deab2bbdd27acd3a9/benchmarks/rac-v1-2026-12-21/RAC-v1-evidence-2026-12-21.zip) (SHA-256 `876c7968dfbc09a6770a998a2c39ebe104c0b62a32c00340516e4a6b85cb5214`).
