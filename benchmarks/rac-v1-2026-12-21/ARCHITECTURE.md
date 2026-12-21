# RAC v1: canonical architecture

[Return to dossier](README.md) · [Mathematics](MATHEMATICAL-CONTRACTS.md) · [Evidence](EVIDENCE.md)

## 1. Identity and scope

RAC v1 is the working name of a deterministic recursive cybernetic automaton. The canonical engineering contract is Rust 2021, standard library only, no unsafe production code, no unhandled panic paths in production code, ordered collections and integer decision arithmetic. These are design requirements; the audit records exceptions rather than claiming every requirement is already met. The archived precursor demonstrated a fault-to-rule loop; the current v1 is a collection of frozen prefabs and process contracts pending integration. It is not a model training claim, an assertion of consciousness, a proof of superintelligence, or a claim of a commercially deployed integrated engine.

The engineering goals are finite resource accounting, independently verifiable observations, retention of useful rules, rejecting regressions, cross-domain functional reuse, long-horizon planning and controlled replacement. Inputs are scoped and evaluated in offline test environments; capability growth is evaluated rather than assumed. Production model, voice and reporting services are separate, not evidence of RAC's capabilities.

## 2. Conceptual architecture (contract, not a running topology)

```mermaid
flowchart TD
  I[Task and independently measured observations] --> A1[A1 Input hygiene]
  A1 --> A2[A2 I/O gating]
  A2 --> A3[A3 Constraint validation]
  A3 --> A6[A6 Bounded direction and precision stages]
  A6 --> A5[A5 Efficiency observations]
  A5 --> P[A12 Failure pressure / progress accounting]
  P --> T[A13 Functional transfer]
  P --> H[A14 Dependency-valid planning]
  T --> H
  H --> X[Proposed change or action]
  X --> V[A7 Veto and regression gate]
  V -->|accepted| E[A15 Replacement and lineage]
  V -->|refused| P
  E --> L[Retained evidence and state]
  L --> A3
  A4[A4 Stop / checkpoint contract] -. interrupts and state recovery .-> A6
  A8[A8-A11 Operational process contracts] -. audit and consolidation .-> L
```

Arrows describe intended data/control flow. The full single-executor graph is not an observed integrated execution in the canonical 11:40 UTC snapshot. In particular A4, cross-module hooks, retry semantics and independent end-to-end acceptance remain unresolved. No permission to operate physical systems is implied.

## 3. Module inventory

| Contract | Purpose | Observed status on 21 Dec |
|---|---|---|
| A1 Epoch Zero hygiene | Normalize input and veto specified contamination | 33-test combined A1+A7 suite freshly rerun; coverage gaps documented |
| A2 I/O gate | Controlled input during synthesis, separate critical-interrupt route | 39-test combined A2+A3+A6 suite freshly rerun; integration interrupt not proved |
| A3 Atomic constraints | Independent observations and constraint consistency | Same 39-test suite; fresh post-correction observation remains a contract |
| A4 Overflow stop/checkpoint | Stop on overflow or contradiction; persist and restore state safely | 30 documented PASS; separate integration acceptance FAIL; fresh rerun blocked by access (not executed) |
| A5 Time-efficiency and telemetry | Prediction versus observed change, time budget and validated gains | 44/44 freshly rerun; sampling / persistence boundary |
| A6 Direction-to-precision | Ordered, bounded stages and localized correction | Same 39-test suite; integrated executor pending |
| A7 External veto | Reject specified false equivalences and forbidden collisions | Same 33-test suite; unit veto verified, broader coverage partial |
| A8 Decode cost | Separate concise machine events from explanatory reports | Operational process contract, not standalone Rust prefab |
| A9 Consolidation | Freeze artifacts, reconcile discrepancies and audit evidence | Operational process contract |
| A10 Formalize prior intuition | Translate conceptual claims to testable integer contracts | Operational process contract |
| A11 Iterative co-evolution | Preserve validated improvements and reject regressions through evidence | Operational process contract |
| A12 Failure pressure | Sat-integer progress and cost accounting, escalation | 9 tests within 36 freshly rerun |
| A13 Functional transfer | Find verified typed compatible resources, including foreign domains | 9 tests within 36 freshly rerun |
| A14 Horizon planner | Dependency-closed budgeted greedy ordering and milestones | 7 tests within 36 freshly rerun |
| A15 Evolution registry | Compare measured return, replace, record in-memory lineage, distinguish defect scopes | 10 tests within 36 freshly rerun |
| Regression/promotion gate | Distinguish validated changes from placebo, regressions and environment limits | 30/30 freshly rerun; environment-error classification defect |
| Composition | One scripted A12→A13→A14→A15 fixture | 1/1, included in 36/36 |

The six source artifact counts are 33 + 39 + 30 + 44 + 30 + 36 = 212. The publicly available [fresh rerun receipt](verification/prefab-rerun.txt) contains 182 tests because A4's 30 documented passing tests were not rerun due to audit access, not a failed assertion. See [source digests and precise provenance](EVIDENCE.md).

## 4. Cognitive evidence mapping

| Agreed dimension | Architecture coverage | Actually observed |
|---|---|---|
| General cognitive competence | Shared typed interfaces, planning and domain-independent selectors | Synthetic cross-domain examples and archived network diagnostic fixture; broad blind domain performance unmeasured |
| Autonomous learning | Archived failure-to-rule acquisition with independent validation and reuse; intended retained state | Earlier integrated fixture on a new instance and new task of the same class; no broad restart-retention evaluation of full RAC |
| Transfer | A13 functional signatures, compatible adapters | Declared available resources from a foreign domain; 9/9 component tests; no arbitrary target discovery demonstrated |
| Reasoning | A3 independent constraints, archived fault isolation, A14 planning | Specific inference and dependency scenarios; no broad held-out reasoning result |
| Autonomy | A5/A12 time accounting plus A14/A6 staged plans | Deterministic planning, scripted composition; no full integrated goal-evaluation receipt |
| Metacognition / self-correction | Fault isolation, validation, regression gate, A15 registry and inspector | Local detection/swap/lineage fixtures; no verified arbitrary executable rewriting or durable whole-system self-improvement |

This is neither a passing nor a failed six-criterion certification. A test of a mechanism differs from a broad test of its competence. The evidence identifies the prototype mechanisms without adding a new category of evaluation.

## 5. Earlier verified experiment (separate archived version)

The 20 Dec archived experiment (commits and fingerprints in [EVIDENCE](EVIDENCE.md)) checks a specific sequence: reject inadequate observation; distinguish a failing evaluator from a genuine object fault; isolate a relevant feature; propose a rule; prevent self-approval; verify with a fresh instance; install the accepted rule; reject a bad candidate and approve a good candidate for an unseen task of the same class. The test uses controlled, preconstructed inputs. This is a genuine executable end-to-end fixture for those contracts, not a claim that the system independently discovered general principles in arbitrary environments.

The archived frozen Domain B fixture adds six scripted network scenarios and deterministic relabelling, with four distinct reported scores. The code tests a hard-coded diagnostic solver with known fixture structure. This is not a six-domain AGI benchmark, and the seven-item checklist tests engineering invariants, not the six agreed cognitive dimensions.

## 6. Acceptance boundary

Integration was NO-GO in the 11:40 UTC canonical freeze. Principal issues: incomplete durable checkpoint semantics, incorrect environment-error classification, incomplete intermodule contract evidence, and missing red-team exam artifact. See [EVIDENCE](EVIDENCE.md) for the named gates and distinctions. A full disk, GPU count, deployment location, owner identity, and model size are not cognitive classification criteria. They matter only insofar as they affect an observed run or the integrity of its evidence.

## 7. Design history

[CPU and memory](CPU-AND-MEMORY.md) · [Rat cortex research](RAT-CORTEX.md)

## 8. Runtime environment and persistent state

[Live memory map and CBMS read path](MEMORY-SYSTEMS.md) · [Recall measurements](verification/memory-observations.json)

The observed memory services are shared infrastructure. No aggregate service metric is scored as a RAC cognitive result.
