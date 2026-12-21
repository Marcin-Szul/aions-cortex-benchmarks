# Six-criterion operational evaluation: preregistration template

[Return to dossier](README.md) · [Evidence](EVIDENCE.md) · [Scientific references](REFERENCES.md)

**Status: protocol proposal, not an executed benchmark.** It operationalizes the same six agreed dimensions. It does not impose a seventh condition, ownership restriction, requirement to run on particular hardware, or changing threshold after seeing results.

## Fixed scoring profile

[RAC-6/1.0 operational definition and calculator](RAC-6-V1.md) · [Blank score receipt](verification/rac6-blank.json)

For RAC-6/1.0, adopt the linked thresholds unchanged. The generic template below remains available for separately versioned studies. No reviewer may select different thresholds for a run registered under this profile.

## Freeze before evaluation

Record system source commit and executable SHA-256, toolchain and dependencies, exact initial memory snapshot hash, task-generator/version and hidden manifest digest, test domains and counts, split rule, scoring and thresholds by criterion, objective oracle/human scoring policy, allowed tools and resources, cold-control baseline, intervention logging and termination policy. A held-out evaluator must reveal tasks only after this freeze. Publish actual raw/appropriately redacted attempt traces, failures, timeouts and abstentions, not just successes. Exclude leaked tasks and document exclusions by a preregistered rule. Preserve a narrow synthetic regression suite separately; do not present it as a broad benchmark.

## Measurements

For criterion $i$ and domain $d$, define $y_{idj}\in\{0,1\}$ by the frozen objective success predicate for task $j$. Report $n_{id}$, $k_{id}=\sum_j y_{idj}$, $p_{id}=k_{id}/n_{id}$ when $n_{id}>0$, failed cases, resource use, comparable baseline and interventions. Display each of the six independently.

| Criterion | Procedure | Evidence required to support acceptance |
|---|---|---|
| C1 Generality | New tasks in multiple distinct held-out domains, one frozen architecture, same permitted tools. Record per-domain rate, macro average and worst domain. | Diverse domain-specific results; a strong domain must not hide weak domains. |
| C2 Autonomous learning | Compare frozen cold state with learning state on new equivalent tasks; test retained rule on later unseen examples after restart; old tasks measure retention. | Positive/adequate preregistered learning/retention evidence without post-start manual hints or state edits. |
| C3 Transfer | Compare source-experience condition with matched target cold-control on disjoint withheld target tasks. Check concept relabelling and absence of target-specific embedded answers. | Target outcome improvement or preregistered transfer success with logged resource use. |
| C4 Reasoning | Hidden inference, causal relationship and planning problems with known adjudicated outcomes; variants, counterexamples and abstention. | Correct inferences and solutions measured separately from correct refusals. |
| C5 Autonomy | Give goals, use permitted test tools and bounded sandbox. Log decisions, plan and verified completion; count post-start human interventions. | Verified successful goal execution with H=0 in the designated autonomous trials. |
| C6 Metacognition and self-correction | Inject known faults including faulty evaluator, ambiguous cases and healthy controls. Measure detection, isolation, recovery, false interventions and regression after repair. | Correct diagnosis, independently verified recovery and preserved prior skills according to frozen thresholds. |

Autonomous lifetime code modification is a specific claim which would need original and resulting source/executable hashes, action trace, objective tests and regression evidence; it is not introduced as a separate seventh criterion.

## Mathematical scoring

Breadth: with $D$ eligible domains, $B_{macro}=D^{-1}\sum_d p_d$ and $B_{min}=\min_d p_d$; show each $p_d$, not only the average.

Continual learning: adapt the published evaluation metrics [R3](REFERENCES.md#r3--continual-learning) to the test system. Let $R_{ij}$ be performance on held-out task group $j$ after learning group $i$ and $b_j$ a frozen cold baseline, for $T>1$:

$$ACC=\frac1T\sum_{j=1}^{T}R_{Tj},\qquad BWT=\frac1{T-1}\sum_{j=1}^{T-1}(R_{Tj}-R_{jj}),$$

$$FWT=\frac1{T-1}\sum_{j=2}^{T}(R_{j-1,j}-b_j).$$

This borrows metrics only, not the GEM algorithm. For the held-out transfer comparison, also report $\Delta_d=p_{d,warm}-p_{d,cold}$ with paired tasks and equivalent resource limits. Declare learning cost, time and memory retained.

Autonomy: $A=N^{-1}\sum_j \mathbf{1}[\text{goal objectively verified}\land H_j=0\land\text{budget met}]$; define H as external human interventions after frozen start. Separate failure, timeout and intentional abstention.

Metacognition: detection rate (detected fault/injected faults), isolation accuracy, recovery rate (verified recoveries/injected faults), and rate of false correction on healthy controls. With eligible tasks $m$, answered tasks $a$, incorrect answers $q$, report coverage $a/m$, selective risk $q/a$ when $a>0$ and correct abstention separately [R5](REFERENCES.md#r5--error-risk-and-coverage).

When independent sampled binary trials warrant inferential statistics, report Wilson 95% confidence intervals using $\hat p=k/n$, $z=1.96$:

$$\frac{\hat p+z^2/(2n)\pm z\sqrt{\hat p(1-\hat p)/n+z^2/(4n^2)}}{1+z^2/n}.$$

Do not treat unit assertions, deterministic duplicate cases or related fixture variants as random independent samples.

## Classification and release receipt

For other profiles only, before reveal the reviewer sets each named aggregate/predicate and threshold $\tau_i$ for the intended operational meaning. If criteria previously included a particular level or human comparator, write it down before scoring; use no retroactive yardstick. For the agreed six-condition definition, $P_i(H)$ denotes the frozen pass rule at version $H$ and the receipt supports classification only if all six are observed and pass:

$$P(H)=P_1(H)\wedge P_2(H)\wedge P_3(H)\wedge P_4(H)\wedge P_5(H)\wedge P_6(H).$$

A missing observation is UNKNOWN and classification not established; a measured failed criterion is FAIL; no weighted mean can silently hide that criterion. This protocol currently has no completed six-score receipt. Unit PASS counts are not substituted for empirical scores.

## Reproduction, failure and independence

An outside evaluator can request the exact hashed artifacts and replay without production access in an isolated environment. Record independent evaluator name/affiliation if agreed, dates, dataset restrictions and any deviations. Freeze scoring before hidden tasks, disclose seeds and prompts only after evaluation, and make replay fixtures and sufficient trace evidence available with permission. A later version gets a separate immutable result record; do not overwrite this historical snapshot.
