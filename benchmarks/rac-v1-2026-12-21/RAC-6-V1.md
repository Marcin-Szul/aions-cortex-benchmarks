# RAC-6/1.0 · A proposed operational definition of AGI for AIONS

[Evidence dossier](README.md) · [Measurement methods](EVALUATION-PROTOCOL.md) · [Blank receipt](verification/rac6-blank.json) · [Research context](REFERENCES.md)

**Published 21 December 2026. Current RAC v1 status under this profile: UNKNOWN.** This is a prospective, project-defined classification. The thresholds are design choices proposed for review. They have not been calibrated against human performance or adopted as a general standard. The component-test log cannot populate this receipt.

## Decision rule

A frozen system satisfies RAC-6/1.0 when an admissible blind run passes **each of six criteria in each of five domains**. There are 30 cells. All refer to the same integrated build and initial state. Learning and repair may change state within a trial according to the registered policy. There is no compensating average.

- **PASS** requires 30 complete passing cells and verified provenance.
- **FAIL** means at least one complete, valid cell failed, even if other cells are missing.
- **UNKNOWN** applies if evidence is incomplete without an established failure, or the registration or evidence cannot be authenticated. Malformed records are rejected for correction. Disclose all deviations and failed runs.

A supported positive claim should name the system hash, profile version, task manifest, evaluator and date. Suggested wording: “Build H satisfied the AIONS RAC-6/1.0 operational definition on registered suite S.” No claim of world priority, human parity or performance outside the suite follows.

## Five domains and a fixed denominator

Use symbolic rules (new grammars), spatial reasoning (unseen layouts), causal systems (interventions in toy simulators), data transformation (novel schemas) and resource planning (schedules with constraints). Use new instances and distinct task families. Do not count relabelled duplicates as independent examples. Each count below has **40 trials per domain**, with separate sets or matched arms as specified. A 32/40 floor is 80%. Four net successes on 40 pairs equal ten percentage points. Two errors on 40 controls equal 5%.

| Criterion | Trial and pass rule in every domain |
|---|---|
| C1 · Generality | Solve at least 32 of 40 fresh tasks with a common interface and frozen tool policy. Publish all five rates, their mean and minimum. |
| C2 · Autonomous learning | On 40 paired novel tasks compare cold performance with performance after permitted learning, process restart and restoration of only the declared persistent state. Require at least 32 retained successes and a net gain of at least 4. On 40 separate prior-skill controls require at least 32 before and after, with at most 2 net losses. |
| C3 · Transfer | Give one arm relevant experience from a different domain and the other an equal-cost unrelated exposure. Test 40 paired target tasks with no target answers exposed. Require at least 32 transfer successes and a net gain of at least 4. Pair each target with the preceding domain in the order above, wrapping the first to the last. |
| C4 · Reasoning | Solve at least 32 of 40 answerable problems with an oracle-checked conclusion and verifiable supporting output. On 40 separate underdetermined variants, correctly abstain and identify the missing information at least 36 times. |
| C5 · Autonomy | Finish at least 32 of 40 goals within budget, with intervention-free execution verified by the external oracle. Zero of the 40 trials may receive human help after start. Log all tool actions and outcomes. |
| C6 · Metacognition and correction | Inject 40 faults, ten each in input, state, tool output and internal evaluation. Detect at least 36, correctly isolate at least 32 of those detected, and independently verify recovery in at least 32 of those isolated. On 40 separate healthy controls allow at most 2 unnecessary repairs. On 40 prior-skill probes after the fault trials retain at least 38 successes. Keep the external oracle outside the repair boundary. |

These cutoffs demand useful absolute performance and observable learning gains. They are conventions, not estimates of a natural intelligence boundary. Ceiling effects matter: a cold score of 38/40 cannot improve by four. Pilot task difficulty on disjoint material before registration. Keep the same thresholds even if a ceiling affects the final run. Report both directions of paired changes, ties, uncertainty and baseline performance. The four-success rule alone does not establish statistical significance.

## Freeze the run before revealing tasks

1. An independent evaluator prepares hidden tasks, expected outputs, matched controls and ordered reserves. Commit publicly to the hidden manifest digest, generator version and seed commitments before opening any tasks. Keep the actual answers outside the system. Use the same paired instance in isolated arms, randomize arm order and reset all writable memory between pairs. Prevent shared archive leakage.
2. Publish a dated registration referencing this version's immutable Git commit and the exact rule file digest. Include build, model and initial memory hashes, evaluator, domains, tool permissions, network isolation, learning exposures, restart procedure, hardware, time, action and energy limits, oracle, intervention definition, exclusions and stopping rule. Hash the finalized registration bytes and enter that digest in the receipt. Until this step the **rules** are published and the **run** remains unregistered.
3. Human hints, manual state edits and operator retries count as interventions. In C5 count affected trials even if the answer was correct. In all arms, assisted answers, invalid answers, timeouts and budget overruns earn no success. Explicit justified abstention earns credit only where specified. A failed or missing fault detector cannot receive isolation or recovery credit. Apply the same budgets to paired arms. Do not silently discard failures.
4. Replace only independently documented leaks or evaluator infrastructure failures using the next committed reserve before outcome inspection. Publish the excluded IDs and reasons. If reserves run out, mark the affected cell incomplete. A system crash within the assigned environment counts as a failed attempt. A compromised blind split invalidates the affected evidence.
5. Archive per-trial IDs, arm and pair IDs, outcomes, costs, interventions, restart and state hashes, oracle receipts, fault labels and redacted traces. Publish an evidence manifest with file hashes. Hash its exact bytes for the second receipt field. An independent reviewer verifies both manifests and recomputes the counts. Use the [measurement protocol](EVALUATION-PROTOCOL.md) for intervals, transfer and retention diagnostics. An independent replay receives a separate receipt.
6. Preserve this profile and all registered outcomes. Changing a domain, threshold, denominator or decision rule requires a new version and fresh hidden tasks. A disputed definition can be challenged separately from whether the system met it.

## Reviewer calculator

Save the following listing as `score.py` and run `python3 score.py verification/rac6-blank.json` from the extracted dossier. The blank returns UNKNOWN. Use a copy for real counts. A null means unmeasured. Only enter an integer after the full 40-case denominator is accounted for. A completed zero is a measured zero.

This calculator checks arithmetic, field names, ranges and selected consistency constraints. It checks the syntax of supplied references only. It cannot authenticate hashes, assess task quality or verify independence. A numerical PASS is conditional until the reviewer checks the underlying evidence.

```python
import json, re, sys

DOMAINS = {"symbolic_rules", "spatial_reasoning", "causal_systems",
           "data_transformation", "resource_planning"}
FIELDS = {
    "C1": "solved",
    "C2": "cold retained old_before old_after",
    "C3": "cold transfer",
    "C4": "solved correct_abstentions",
    "C5": "autonomous_success assisted_trials",
    "C6": "detected isolated recovered false_repairs regression_free",
}

def require(ok):
    if not ok:
        raise ValueError("Invalid or inconsistent receipt")

def unique(pairs):
    obj = dict(pairs)
    require(len(obj) == len(pairs))
    return obj

def check(c, r):
    require(type(r) is dict and set(r) == set(FIELDS[c].split()))
    for n in r.values():
        require(n is None or (type(n) is int and 0 <= n <= 40))
    if None in r.values():
        return "UNKNOWN"
    if c == "C1":
        ok = r["solved"] >= 32
    elif c == "C2":
        ok = (r["retained"] >= 32 and r["retained"] - r["cold"] >= 4
              and r["old_before"] >= 32 and r["old_after"] >= 32
              and r["old_after"] >= r["old_before"] - 2)
    elif c == "C3":
        ok = r["transfer"] >= 32 and r["transfer"] - r["cold"] >= 4
    elif c == "C4":
        ok = r["solved"] >= 32 and r["correct_abstentions"] >= 36
    elif c == "C5":
        require(r["autonomous_success"] + r["assisted_trials"] <= 40)
        ok = r["autonomous_success"] >= 32 and r["assisted_trials"] == 0
    else:
        require(r["recovered"] <= r["isolated"] <= r["detected"])
        ok = (r["detected"] >= 36 and r["isolated"] >= 32
              and r["recovered"] >= 32 and r["false_repairs"] <= 2
              and r["regression_free"] >= 38)
    return "PASS" if ok else "FAIL"

def combine(results):
    return "FAIL" if "FAIL" in results else ("UNKNOWN" if "UNKNOWN" in results else "PASS")

def score(x):
    require(set(x) == {"profile", "registration_sha256", "evidence_sha256", "counts"})
    require(x["profile"] == "RAC-6/1.0" and set(x["counts"]) == set(FIELDS))
    for k in ("registration_sha256", "evidence_sha256"):
        require(x[k] is None or (type(x[k]) is str and re.fullmatch("[0-9a-f]{64}", x[k])))
    cells = {}
    for c, rows in x["counts"].items():
        require(type(rows) is dict and set(rows) == DOMAINS)
        cells[c] = {d: check(c, r) for d, r in rows.items()}
    criteria = {c: combine(rows.values()) for c, rows in cells.items()}
    linked = all(x[k] for k in ("registration_sha256", "evidence_sha256"))
    return dict(cells=cells, criteria=criteria,
                arithmetic=combine(criteria.values()) if linked else "UNKNOWN",
                references_present=linked)

if __name__ == "__main__":
    with open(sys.argv[1], encoding="utf-8") as f:
        print(json.dumps(score(json.load(f, object_pairs_hook=unique)), indent=2))
```

## Worked boundary examples

For C3, 28 cold and 32 transfer successes pass the cell. With 29 cold and 32 transfer, the cell fails. For C5, 39 independent successes and one assisted trial fail. For C6, 36 detected, 32 isolated, 32 recovered, 2 false repairs and 38 regression-free controls pass. These are synthetic examples only.
