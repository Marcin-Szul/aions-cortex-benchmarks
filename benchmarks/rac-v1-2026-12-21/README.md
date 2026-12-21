# RAC v1 — Architecture and Evidence Dossier

**Recursive Cybernetic Automaton, version 1** (*Rekurencyjny Automaton Cybernetyczny*). AIONS research by Marcin Szul. Evidence snapshot: **21 December 2026, UTC**.

> **Research status:** implemented and tested cognitive-architecture prototypes; empirical AGI classification remains an open claim. This publication separates proven contracts, observed test outcomes, and the broader hypothesis. It is not a declaration that an integrated RAC v1 has already passed a six-competency blind evaluation.

## Prospective evaluation

[RAC-6/1.0 operational definition and calculator](RAC-6-V1.md) · [Blank score receipt](verification/rac6-blank.json)

The proposed AIONS profile fixes six criteria across five domains. No completed blind run is reported. Current classification under this profile: **UNKNOWN**.

## Research notes

[Live memory map and CBMS read path](MEMORY-SYSTEMS.md) · [Recall measurements](verification/memory-observations.json)

[CPU and memory](CPU-AND-MEMORY.md) · [Rat cortex research](RAT-CORTEX.md)

This edition includes measured archive retrieval, hardware placement and research provenance. It preserves the original test results.

## Evidence at a glance

| Evidence | Outcome | Scope |
|---|---:|---|
| Fresh rerun, 21 Dec 15:09–15:10 UTC | **182/182 PASS**, 5/5 compilations and 5/5 executable exits 0 | Five unchanged standalone Rust prefabs; original source hashes matched |
| Canonical consolidated suite, 21 Dec 11:40 UTC | **212/212 documented PASS** | Six prefabs; includes 30 A4 tests not included in the fresh rerun |
| A12–A15 composition | **1/1 PASS**, included in 36/36 | Scripted finite composition of pressure, transfer, planning and replacement |
| Earlier archived closed-loop experiment, 20 Dec | **74/74 documented PASS** | Eight crates; includes an end-to-end rule acquisition/reuse scenario; distinct version |
| Full reference aggregate | **589 owner-reported** | Not independently rerun or reconstructed; not additive to these rows |
| Integrated RAC v1 gate | **NO-GO** at the canonical freeze | Unit success does not override acceptance failures |
| Six-dimension AGI evaluation | **Not established in this snapshot** | Six mechanisms are represented in the architecture; no integrated six-score receipt located |

**Rerun clarification:** the 30 A4 tests are documented as passed in the canonical suite. The audit did not execute them because the source machine was unreachable. This is an audit-access limitation, not a failed test; the 182/182 rerun is a subset of the recorded 212/212, not a revised failure rate. A separately documented A4 integration-acceptance issue must not be conflated with either count.

These counts overlap where explicitly identified; do not sum them. A SHA-256 digest binds bytes, not the truth of an assertion about those bytes. The rerun is a fresh internal audit, not a signed attestation or an independent third-party replication.

## Read the dossier

1. [Architecture, interfaces and version boundaries](ARCHITECTURE.md)
2. [Mathematical contracts, arguments and counterexamples](MATHEMATICAL-CONTRACTS.md)
3. [Evidence registry, source fingerprints and acceptance gaps](EVIDENCE.md)
4. [Six-criterion falsifiable evaluation protocol](EVALUATION-PROTOCOL.md)
5. [Peer-reviewed research and benchmark references](REFERENCES.md)
6. [Machine-readable results](verification/results.json) and [observed rerun stdout](verification/prefab-rerun.txt)
7. [Verification instructions](VERIFICATION.md) and [file integrity manifest](SHA256SUMS)

## Reproducibility boundary

This repository follows **Open Verifier, Closed Engine**: the public dossier includes inspected source fingerprints, sanitized test output, test names, exact compiler invocations, architecture, mathematical reasoning and a prospective evaluation specification. The proprietary engine source, access credentials, private infrastructure coordinates and unrelated personal data are not redistributed. An authorized reviewer can match the original sources against their published digests and reproduce the five runs; a reader without source access can validate dossier integrity and ascertain the recorded results, but cannot independently re-execute the proprietary engine. Public readers should not confuse artifact availability with external result reproduction.

The formal arguments below address deterministic constraints of the currently reviewed code. They do not mathematically prove universal intelligence. By the project's operational definition, all six competencies must be supported by the declared empirical scoring rule, not by a moving seventh requirement.

## Invitation to independent reviewers

We invite researchers, mathematically minded engineers and independent evaluators to examine the architecture, verify the published fingerprints and test receipts, challenge the stated mathematical contracts with explicit counterexamples, and conduct the declared six-competency tests on the frozen system. We welcome replication, correction and contrary evidence. Please distinguish an access/setup problem, a failed execution, a failed assertion, and a failed system-level acceptance criterion; they are different findings. Start with [verification instructions](VERIFICATION.md) and file reproducible findings against the linked benchmark repository. A failure to access an artifact is not evidence of failure of the artifact.

Research documentation, not a peer-reviewed publication. No cited author, venue or benchmark organization endorses the RAC claim.
