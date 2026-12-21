# RAC v1 on CPUs — knowledge, reflexes and cache locality

[Evidence dossier](README.md) · [Module inventory](ARCHITECTURE.md) · [Test records](EVIDENCE.md)

21 December 2026 · Design history and proposed measurements

For the observed deployment, see the [hardware and CBMS memory map](MEMORY-SYSTEMS.md). The hardware cache and the application archive share a label but operate at different layers.

## What travels from memory to a decision?

Consider a recurring classification task. A compact table can map a familiar cue to a candidate action. An unfamiliar cue requires a lookup in the larger fact store. In both cases the candidate still needs to pass the applicable checks before execution. This example explains the intended division of labour. It is not a recorded benchmark.

| Layer | Intended role | Evidence available |
|---|---|---|
| Knowledge in RAM | Store named facts, relationships and indexes for queries that require context. | A 19 December engineering note describes an earlier process of roughly 250 MB including knowledge and names. This is a historical estimate for the process, not a model-size measurement. |
| Fast lookup on CPU | Arrange frequently reused numeric tables to exploit cache locality. | The same note proposes a table below 1 MB. Actual cache residency, hit rate and speedup remain unmeasured in the public evidence. |
| Two CPU sockets | Separate candidate generation from checking and compare local with remote memory access. | Proposed deployment on two [Intel Xeon E5-2687W v3 processors](https://www.intel.com/content/www/us/en/products/sku/81909/intel-xeon-processor-e52687w-v3-25m-cache-3-10-ghz/specifications.html), each with 25 MB of cache. Each socket has its own cache. Capacity alone gives no guarantee of residency. |

## What RAC inherited

The earlier experimental branch used the name `noworodek-cyc`. Its Cyc-inspired idea was to query explicit facts and relationships. The name does not establish that RAC contains Cycorp's proprietary engine or full knowledge base. The project makes no such distribution claim.

The 21 December consolidation record maps the earlier hemisphere wiring and regulator to A6, A5 and A12. It also maps independent observation to A2/A3/A5 and action gating to A6/A7. These mappings describe design lineage. Some consolidation work was pending at the evidence freeze. See the [acceptance boundary](ARCHITECTURE.md#6-acceptance-boundary).

## How to test the efficiency claim

1. Freeze a task set with repeated and unseen cues, reference answers and an identical initial memory image. Run the full indexed lookup as a baseline. Repeat with the compact lookup enabled, holding the remaining checks fixed.
2. Compare cold and warm runs separately. Record CPU model, thread placement, memory placement, table bytes, compiler flags and whether any accelerator was active. Randomize run order and retain failed tasks.
3. Report exact-answer accuracy, median and 95th-percentile latency, last-level cache misses per thousand instructions and energy per correct answer. Record the counter definitions and measurement boundary. Package-only energy and wall energy need separate columns.
4. Divide total joules across **all** attempts by the number of correct answers. With zero correct answers report the metric as undefined. A lower cost at comparable accuracy would support the efficiency hypothesis. A faster run alone cannot establish that cache locality caused the change.

The [component tests](verification/results.json) measure functional behaviour. They contain no hardware-counter or energy results. No biological equivalence follows from these tests.
