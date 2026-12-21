# Mathematical contracts: claims, proof boundaries, counterexamples

[Return to dossier](README.md) · [Architecture](ARCHITECTURE.md) · [Evidence](EVIDENCE.md)

The following are source-level arguments for the reviewed A12–A15 prefab (SHA-256 `f7808d6a94cb478506dd559d430755955761c20575201df57e0ac02db2b92b9d`). They are conditional invariants of defined state transitions, not machine-checked proofs of a complete agent. The original artifact was hashed and its 36 tests freshly rerun with exit code 0. Mathematical counterexamples below are deductions from source inspection, not claims of additional executed tests.

## A12. Monotone resource accounting and escalation

Let $U=2^{64}-1$, $\operatorname{sat}(x)=\min(U,x)$ on nonnegative integers. For a retained state with total time $T$, cost $C$, elapsed time $e\ge0$, and nonnegative event cost $c$:

$$T'=\operatorname{sat}(T+e), \quad C'=\operatorname{sat}(C+c).$$

Progress does not subtract from $T$ or previously accumulated $C$. Since saturating addition is monotone on its bounded domain, $T'\ge T$ and $C'\ge C$. Induction on a finite sequence establishes nondecreasing accounting while state is retained.

Let $k$ be the saturating failure/idle streak, $b>0$ base cost, and $n/d\ge1$ valid configured growth ratio. Before saturation the unsmoothed recurrence is $v_0=b$, $v_{i+1}=\lfloor v_i n/d\rfloor$ (with a +1 lower increment if integer rounding would otherwise stall and $n>d$); values saturate at $U$. Thus $v_i$ is nondecreasing and grows when $n>d$ and not saturated. Failure charges $v_k$; idle adds its configured penalty. Thresholds yield continue, change, transfer or halt decisions. Progress can reduce current pressure, not elapsed accounting.

**Boundary:** constant ratio $n=d$ is legal; strict exponential growth, finite termination in all configurations, and persistence across restart do not follow. A halt decision must actually be enforced by the caller. Fresh A12: 9/9. Named checks: `a12_progress_resets_streak_but_never_refunds_time`, `a12_fractional_growth_factor_is_deterministic`.

## A13. Typed functional compatibility

Let $r$ be a registered resource with ID, verified flag, input/output kinds, interface, and declared maximum capacity $C_r$. An eligible resource has a different ID from the failing part, verified status, matching input/output kinds, and either exact interface or declared compatible adapter of capacity $C_a$. Effective capacity is $C_r$ with no adapter or $\min(C_r,C_a)$ with an adapter; admissibility requires it to meet $C_{required}$.

Selection orders admissible resources lexicographically by adapter requirement, adapter time cost, same-domain flag, decreasing effective capacity, then stable ID. It follows directly from filtering before selection that every successful return satisfies the declared compatibility predicate. Cross-domain preference is conditional on preceding keys. Refusals are explicit when no compatible candidate exists.

**Boundary:** truthful signatures and meaningful independent verification are assumptions. Equality of labels and a recorded Boolean cannot prove physical interchangeability. The routine searches existing entries; it does not demonstrate discovery of arbitrary unregistered concepts or synthesis of a previously unavailable adapter. Fresh A13: 9/9. Named checks: `a13_transfers_across_foreign_domain_by_function_physics`, `a13_rejects_adapter_bottleneck_capacity`, `a13_prefers_cross_domain_over_same_domain_tie`. A scripted network-to-hydraulics fixture uses declared compatible signatures and capacities, not unsupervised acquisition of a new domain.

## A14. Dependency validity, budget, finite planning

For finite directed acyclic graph $G=(V,E)$, each step has nonnegative gain $g_i$ and positive time cost $t_i$. Fix budget $B$. For selected set $S$, let $D_i$ be the unfinished dependency closure of candidate step $i$. Admit $D_i$ only when $\sum_{j\in D_i}t_j\le B-\text{spent}$. Rank admitted closures by ratio

$$r(D_i)=\frac{\sum_{j\in D_i}g_j}{\sum_{j\in D_i}t_j}.$$

The implementation compares using saturated u128 cross-products; they are exact when neither product saturates, with deterministic cost and ID tie breaks.

**Proof by induction:** initially $S=\varnothing$ and spent is zero. An admitted closure contains every prerequisite not in $S$. Appending its elements in the validated topological order preserves dependency closure and order; it adds no duplicate and maintains spent $\le B$. Each successful iteration adds at least one unpicked step from a finite graph, so there are at most $|V|$ successful iterations.

**Not an optimality proof:** this is a greedy ratio algorithm, not a solver for the global knapsack optimum. Counterexample with budget 10 and independent steps A=(gain 18, cost 6), B=(14,5), C=(14,5): A has higher ratio 3 versus 2.8; choosing A leaves budget 4, yielding gain 18, whereas B+C yields 28. This falsifies a universal global-maximization interpretation. Fresh A14: 7/7. Named checks: `a14_plans_multi_stage_graph_with_milestones`, `a14_detects_three_node_cycle`, `a14_deterministic_tie_break_and_budget_cutoff`.

## A15. Local improvement and lineage

For positive costs let measured return $r(m)=g_m/t_m$. Asset classification against threshold $\alpha$ in milli-units is $1000g_m\ge\alpha t_m$ (zero-cost cases are explicitly handled separately). Comparison of two positive u64 quantities via cross-products fits u128.

A successful replacement through the reviewed swap API requires a known slot, chronological validity, a verified and compatible candidate not previously marked dead-end, and strictly better measured return. An active Asset requires a forced defect to be replaced. The swap records the retired element and marks the old ID dead-end in the in-memory registry. Under these API assumptions a successful swap improves the designated return metric and the archived state preserves the old entry.

**Not necessarily an Asset:** with $\alpha=1000$, old gain/time=(1,100), new=(2,100), both returns are below threshold even though the latter is better. Thus local improvement is weaker than guaranteed Liability→Asset promotion. Direct registration can overwrite a slot; no global archive invariant is asserted across bypass paths. No durable crash-atomic persistence, external-independent discovery of better candidates, or autonomous source-code rewriting follows.

Fresh A15: 10/10. Named checks: `a15_swaps_liability_to_asset_and_archives_lineage`, `a15_blocks_redeploy_of_dead_end_module`, `a15_distinguishes_foundation_from_single_element_defect`. The additional 1/1 `e2e_a12_to_a13_to_a14_to_a15_pipeline` uses a pre-registered transfer resource and two preloaded DAG steps. This is a finite composition fixture, not a general-purpose runtime qualification.

## Separation of formal versus empirical claims

The proofs concern formal relations under declared assumptions. Empirical generality, autonomous learning, transfer, reasoning, autonomy and metacognitive correction are separate observable behaviours. No algebraic rearrangement of local invariants implies performance on unspecified tasks.

Let $C_i$ be the agreed criterion $i$, $P_i$ its preregistered acceptance predicate, and $H$ a frozen version. The classification rule is

$$\operatorname{AGI}_{\text{operational}}(H)=\bigwedge_{i=1}^{6}P_i(H).$$

The conjunction has six terms, not seven. A missing result is UNKNOWN, not PASS or a proven failure. The [evaluation protocol](EVALUATION-PROTOCOL.md) defines measurements; threshold selection remains preregistered by the evaluator before hidden task reveal. Do not apply sampling confidence intervals to correlated implementation assertions; a successful finite benchmark supports the tested scope, rather than mathematical success on every conceivable task.
