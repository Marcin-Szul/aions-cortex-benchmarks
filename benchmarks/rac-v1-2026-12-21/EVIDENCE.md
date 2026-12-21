# Evidence registry and provenance

[Return to dossier](README.md) · [Architecture](ARCHITECTURE.md) · [Mathematical contracts](MATHEMATICAL-CONTRACTS.md) · [Verification](VERIFICATION.md)

## 1. Evidence levels and scope

- **RERUN_PASS:** source bytes were directly hashed, compilation and execution observed by the audit; raw sanitized stdout retained.
- **DOCUMENTED_PASS:** original recorded result in canonical source material; still a documented passing result, even if not rerun in this audit.
- **SOURCE_INSPECTED:** code/artifact actually read; mathematical or engineering interpretation is bounded by the inspected version.
- **BLOCKED_ACCESS:** the audit could not acquire/execute the artifact; not a test result or product failure.
- **ACCEPTANCE_FAIL:** a separately documented engineering acceptance criterion was not met, even if component tests passed.
- **UNKNOWN/PROTOCOL_ONLY:** no applicable empirical receipt found or the measurement has not been performed here.

A contemporaneous document is evidence of its recorded result. Fresh reruns provide additional independent-observation evidence; inability to rerun neither falsifies the original test outcome nor establishes a new failure. Access failures, compiler failures, assertion failures, and acceptance findings have distinct meanings.

## 2. Original source fingerprints and test counts

All six fingerprints are from the canonical MEGA LEPPER (21 Dec 11:40 UTC). Five were freshly hashed and matched. The 30 A4 tests are documented PASS; the fresh audit did not reach their source/execution environment. This is recorded as BLOCKED_ACCESS rather than FAIL.

| Source basename | Modules | Canonical tests | Fresh test execution | Original SHA-256 |
|---|---|---:|---|---|
| rac_v1_contamination_gate.rs | A1 + A7 | 33/33 PASS | 33/33 PASS | `77874fcbbc0a16611d5ea2fd9ace5fc8056b84e766460c2816499a25ae113bc5` |
| rac_v1_cycle_arbiter.rs | A2 + A3 + A6 | 39/39 PASS | 39/39 PASS | `3aaccc1a251077fb454dbb83199a0dd5c8825698005108cb73069114ac77b538` |
| rac_v1_overflow_guard.rs | A4 | 30/30 PASS | NOT RUN — BLOCKED_ACCESS | `bd07156ced1c626b27104f5b23b58e0c96bdbd32eb9530fe3c6c88804f05f652` |
| rac_v1_efficiency_drive.rs | A5 | 44/44 PASS | 44/44 PASS | `fc33b6ad5cf7911a1144ef258fe1c46645b89bbea0ccf1f3742deb842e704ab7` |
| rac_v1_regression_gate.rs | Regression | 30/30 PASS | 30/30 PASS | `26156e2c67abe474aa3bc2cc4bd0c127ab5f7b0b33e2f11a3fa1932063ac04e0` |
| rac_v1_evolution_engine.rs | A12–A15 + composition | 36/36 PASS | 36/36 PASS | `f7808d6a94cb478506dd559d430755955761c20575201df57e0ac02db2b92b9d` |
| **Total** | Six prefabs | **212/212 DOCUMENTED PASS** | **182/182 RERUN PASS; 30 not executed** | — |

All five reruns compiled with `rustc --edition 2021 --test -D warnings`, exited 0, and executed with `--test-threads=1`, exited 0. The fresh 182 are a subset, not an addition to 212. No failed compiler, executable, or assertion was observed in those five runs. The 30 A4 results should not be scored as 30 misses or failures.

[Observed stdout, full 182 test names](verification/prefab-rerun.txt) · [Machine-readable results](verification/results.json)

**Rerun log SHA-256:** `380339c606a9f9ab22a5531e5ceae4f4a0ef5fca344842937b9eb8d27e97ca0a`.

The observed tool output was sanitized only for host names, local paths, device IDs, PID and SSH transport noise; exact source basenames, hashes, compiler versions, test names, result counts and exits retained. The log is an unsigned internal audit transcript, not a claim of a cryptographically authenticated outside witness. The A4 audit connection could not be established, and its authorized device was offline. No host authentication bypass was attempted.

### Rerun toolchain

| Environment | UTC | Compiler | Tests |
|---|---|---|---:|
| Linux x86_64 workstation | 2026-12-21 15:10:09 | rustc 1.99.0 (b940084d7 2026-09-28), LLVM 23.1.1 | 102 |
| Linux x86_64 lab VM | 2026-12-21 15:09:55 | rustc 1.100.0 (0ef1bc386 2026-11-09), Fedora 1.100.0-1.fc45 | 80 |

Sources were unchanged; build output was isolated in temporary directories. No production service was stopped or altered.

### A12–A15 test breakdown (subset of 36)

| Mechanism | Count | Representative executed tests |
|---|---:|---|
| A12 pressure/accounting | 9/9 | progress resets streak without refund; fractional growth; escalation |
| A13 transfer | 9/9 | cross-domain typed transfer; adapter bottleneck; refusal and priority |
| A14 planning | 7/7 | DAG stages and milestones; cycle rejection; budget cutoff |
| A15 registry / inspector | 10/10 | improvement and lineage; dead-end block; defect scope |
| Composition | 1/1 | `e2e_a12_to_a13_to_a14_to_a15_pipeline` |

Full named assertions are preserved in the log, and the corresponding predicates and counterexamples are in [MATHEMATICAL-CONTRACTS.md](MATHEMATICAL-CONTRACTS.md).

## 3. Historical-source registry (access-controlled originals)

Original documents were read directly in the authorized lab state and matched against archived records and the coordination task; the following digests are of originals, not the public summaries. The public dossier does not expose the source hosts or private repository contents. Asana and CBMS are access-controlled references; an outsider without authorization cannot independently retrieve them. No locator below is represented as a publicly downloadable source.

| ID | Original document basename | Timestamp | Original SHA-256 | Evidence scope |
|---|---|---|---|---|
| D1 | 2026-12-21-RAC-V1-MEGA-LEPPER.md | 21 Dec 11:40 UTC | `14913702c042db79c1b12ffda1834c70630682f0767bf4e3b9dfc62114b4e634` | 212/212 documented; 589 owner-reported aggregate; integrated acceptance gate NO-GO |
| D2 | 2026-12-21-RAC-V1-CONSOLIDATION-AUDIT-PRE-MEGA-LEPPER.md | 21 Dec 11:34 UTC | `eade5617a70280b401ec9bfe75892ef80a50744c50da40d4f1a869f03a6377c8` | consolidation and cross-contract review |
| D3 | 2026-12-21-RAC-V1-A12-A15-EVOLUTION-ENGINE.md | 21 Dec 11:30 UTC | `744f88a2d7eb6d73a9a2b88ecb85db013fbe1f0436a42c01c823f54ac76d763a` | 36/36 documented, now independently rerun by internal audit |
| D4 | 2026-12-20-RUN-12-NOWORODEK-CLOSED-LOOP.md | 20 Dec | `30917e31891549b5fbda213947916e971b448fd0d9d91de66349fef7049e10aa` | 74/74 historical aggregate across 8 crates, specific closed-loop fixture |

**Coordination cross-reference:** [Canonical AIONS task, access required](https://app.asana.com/1/1212466479846504/project/1219479440101227/task/1221636059930439). Recorded comment identifiers: 1221724311048760 (D1); 1221724194988003 (D2); 1221724195025278 (separate A4 acceptance delta); 1221724086311985 (D3); 1221722666315793 (shared acceptance audit); 1221722597010613 (116/116 earlier review). These are comment identifiers, not task URLs.

**CBMS records:** canonical entries 437 and 438; archive event cx_b597c45eb784d8e961f67b42 (21 Dec 11:40), cx_f7ae7b6ace9c793a3ac17dac (21 Dec 11:30), tagged CLAIM in the archive, checked against direct documents. The archive is historical provenance, not an independent live test runner.

**CEREBRO reconciliation:** checked at 15:09 UTC; ATS overall UNKNOWN (one session verified), TLE STALE; CEREBRO's separate Asana and CBMS integrations UNKNOWN because its dedicated credentials were unavailable. Direct authorized Asana, CBMS and source-file reads provided the corroboration, not CEREBRO certification. The audit found no newer canonical integration receipt at that time.

### Archived precursor immutable fingerprints

The following are **distinct, archived precursor versions** inspected locally; internal commit IDs are not represented as public GitHub commits. Source SHA-256 allows an authorized reviewer to match files without shell access to the original host.

| Precursor commit ID | Purpose |
|---|---|
| `8fc75c085b3e0cefa6cf247c9944d72ec016d7b5` | Record verified bridge and initial drop-in |
| `bf3cddd7a8a3ae5f55041040795abdfbb51523b0` | Closed-loop acquisition and validation E2E |
| `72bfe49eb68d9d68150de0fb0db123e453a562de` | Deduplication, snapshot, protected memory and action constraints |
| `90ebf4a26142827843dc537f91d2f518627d9af2` | Frozen Domain B exam and seven-contract acceptance |

| Inspected file | SHA-256 |
|---|---|
| Archived closed-loop tests | `4c0730b6b9ab1bcc16acc8a0c4e2f680a7b148d732d129793ee2d82799e93907` |
| domain_b_exam.rs | `f630277e0dd0f2c0655d2bf33d19dc90be1ab471e18bf3175a9e5e1df5ef6a10` |
| acceptance_7x_tak.rs | `dab391fbc4514e423663b0e3f044a74174f26030d9b045455946d874ae7ed4c6` |

The 20 Dec Run12 document recorded 74/74: 22 + 11 in two relevant crates, 41 across six unchanged siblings. The source for `closed_loop_e2e_oracle_fault_isolate_draft_relay_canon_unseen_pass` was inspected, showing a controlled rule learned from a failure, independent verifier instance, canonical promotion, and application to a new task of the same class. The 7xTAK suite contains six invariant/control checks and a frozen Domain B exam check; the latter has six network scenarios and four scores. Neither suite is the declared six-competency general cognition benchmark. The 74/74 count is not added to the 212/212 count.

## 4. Acceptance findings: different from the passing tests

The 11:40 UTC canonical document specifies NO-GO for the offline integrated assembly. Four recorded engineering blockers:

1. A4: checkpoint/overflow acceptance issue involving stop-state lifecycle, durable persistence, recovery and bounded repeated restoration. A4's separately documented 30/30 unit test result stands; this is not a newly failed rerun.
2. Regression gate: environment resource shortage is classified incorrectly as a permanent candidate defect; a resource problem should be differentiated from a candidate failure. Disk capacity itself is not evidence against intelligence.
3. Cross-module integration: multiple interface checks were partially or not yet established at the freeze; one of eight was closed at unit level. Integrated invariant coverage remains unverified.
4. Separate red-team exam file absent from the canonical local freeze; no execution receipt for that artifact was found.

These are reported acceptance findings, not evidence that the previous passing tests were fabricated or invalid. They must not be substituted for cognitive capability scoring. This report does not fix them, alter architecture or operate production systems.

## 5. Six-competency result status

The architecture implements mechanisms relevant to all six agreed dimensions, with the scope in [ARCHITECTURE](ARCHITECTURE.md). A targeted search of canonical state, Asana and CBMS and inspection of available tests did not locate an integrated, separately scored six-competency blind evaluation. This is a limit of the evidence reviewed, not proof that such a run does not exist. If the owner or an outside evaluator identifies a version-pinned six-score artifact, it can be added and scored against the unchanged [protocol](EVALUATION-PROTOCOL.md). Do not force a false PASS or FAIL out of an unknown measurement.

The 589 full reference total was explicitly attributed to the owner in D1; the base was not rerun during that freeze. Without the complete manifest, it is not appropriate to silently equate 589 to fresh successes or to add it to the overlapping totals.

## 6. Negative and missing evidence policy

Do not reinterpret a blocked audit as product failure, nor a passed component test as a proof of broader behaviour. A valid contradictory observation should identify the version, artifact hash, command, environment, expected predicate, actual outcome and reproducible trace. Access and infrastructure failures are reported explicitly as such. Corrections to this dossier should preserve the original snapshot and include updated provenance.
