# Where AIONS keeps state and how CBMS recall works

[Evidence dossier](README.md) · [CPU design](CPU-AND-MEMORY.md) · [RAC modules](ARCHITECTURE.md) · [Machine-readable observations](verification/memory-observations.json)

**21 December 2026 UTC · Internal, read-only inspection.** The host runs several independent workloads. A running memory service shows what an authorized client can retrieve. Whether a particular RAC decision used a retrieved record requires a trace of that decision.

## One question, two reads

We asked the shared archive for six current results about an earlier public engineering note, then repeated the query. We compared the ordered record identifiers and returned excerpts privately. Both matched in all six positions. The service marked all twelve returned hits exact.

| Request | RAM hits | Archive hits | Index stage | Decode stage | Total |
|---|---:|---:|---:|---:|---:|
| First observed | 2 | 4 | 506.4 ms | 6.9 ms | 516.0 ms |
| Repeat | 6 | 0 | 477.2 ms | 2.5 ms | 482.6 ms |

The second request reused all six decoded records. The index stage consumed over 98% of the reported total in each request. Improving the payload cache alone would leave most of this particular lookup untouched. The first request already had two hits. These two observations cannot establish a cold-start latency, a typical speedup or a causal effect. An archive hit can still be served by the operating system's file cache.

## What happens to an event

1. **Capture.** A watcher forwards eligible events to the context service. The manager splits long text, estimates token cost, handles duplicate events and links revisions. It constructs a Hangul address from the record ID and requests a KR reference from the CBMS service. Encoding can be deferred and retried.
2. **Persist.** The archive groups records into compressed, encrypted frames. It appends them to segment files, synchronizes the file, reads the frame back and checks identity and content digests. A SQLite transaction then records offsets, searchable postings and revision links. Recovery code handles an unindexed tail.
3. **Cache.** After the archive call succeeds, decoded copies enter a process-local RAM cache. Access refreshes recency. Under pressure, the cache discards the least recently used copies. Their durable records remain in the archive.
4. **Find.** The service converts the query to search terms and can ask the knowledge graph for related terms. It ranks indexed matches using term frequency, inverse document frequency, length and term coverage, with a penalty for superseded records. A current-only filter can exclude them. Access and scope filters constrain retrieval.
5. **Read.** Selected records come from RAM when available. Otherwise the archive reads the indexed frame, decodes the record and returns a copy to RAM. A client can request an excerpt or a full record. The calling application decides what to put into a model's active context.

## Memory map

| Layer | Where it lives | What a restart means |
|---|---|---|
| Active inference context | Model server and client session state. The observed Qwen server used a unified KV cache with 196,608 configured context positions and three slots. | In-flight KV state is volatile. A transcript can be used to reconstruct context. The slot count must not be multiplied by the shared capacity. |
| CBMS L2 | Host RAM, with a configured budget of 1,000,000 estimated tokens. The estimator rounds each chunk's string length divided by four up to an integer. | Decoded copies can be repopulated on demand. The watcher reported automatic compaction disabled. Its 120,000-token threshold is a separate setting. |
| CBMS L3 | Segment files and a SQLite index in WAL mode on mirrored SSD storage. | Committed history has a durable representation. A live power-loss recovery test was outside this inspection. |
| Structured memory | A separate SQLite database on the SSD mirror, with memory rows, full-text index, typed relations and logs. | Committed rows persist independently of the hot cache. A separate disk pool contained dated backup files for this database. |
| Earlier symbolic prototype | Indexed concept blocks on disk. The reviewed loader reads data and offsets into RAM and builds relation tables for deterministic checks. | Reloading the store reconstructs these structures. This path can run without querying the conversational archive. |
| Learned parameters | Published generation files on disk. Serving processes load weights into working memory and accelerator memory. | Accepted weights can be loaded again. Saving a conversation does not itself retrain a model. |

**Two meanings of L3.** Each processor has a 25 MiB hardware last-level cache. CBMS L3 is an application name for the persistent archive. No CPU cache residency is inferred from a CBMS cache hit.

## What “computing in CBMS” means here

The inspected Noworodek LME serving implementation encodes input with a fixed CBMS vocabulary, checks the encoding round trip, predicts symbol IDs and decodes the result. The published generation descriptor reported **58,296 vocabulary entries, 15,186,304 parameters, an eight-position sequence and the cbms-u16 format**. This gives a concrete example of computation over CBMS symbols. A separate duplex runtime used its own model and tokenizer. MiMi's Qwen server has its own inference context.

The earlier symbolic engine used numeric concepts and relationships to match requirements, reject conflicts and identify missing slots. The conversational archive, this symbolic store and the learned predictor have distinct jobs. The [RAC evidence record](EVIDENCE.md) still governs integrated acceptance. Archive durability by itself cannot resume a partially executed RAC operation. That requires a compatible checkpoint, including the operation's progress and version.

## Hardware and placement observed

| Component | Observed role |
|---|---|
| Compute host | Two Xeon E5-2687W v3 processors, 40 logical CPUs, two NUMA nodes, 128 GiB installed RAM. Linux reported about 125 GiB usable. |
| Tesla P40 | Qwen 35B-class inference with quantized key and value caches. The driver exposed 23,040 MiB. |
| Two Tesla M60 devices | 8,192 MiB each. One hosted the omni model and duplex runtime. The other hosted the CBMS predictor, embeddings and speech recognition among its workloads. |
| Storage | The two SSDs form a ZFS mirror for the memory services. Model files and published predictor generations were observed on a separate HDD pool. The lab guest uses an SSD-backed system disk and an HDD-backed runtime disk. |
| Lab guest | 20 virtual CPUs. The hypervisor configuration allowed 36 GiB with a 12 GiB balloon target. The guest reported roughly 11 GiB usable during inspection. The lab ran the watcher, agent harness and Cerebro processes. |
| Operator workstation | Browser and local interaction workloads on an i7-6820HQ workstation with NVMe storage and a Quadro M2000M. Its resources are separate from the compute host. |

These are colocated workloads, not a minimum hardware specification for RAC. No measurement here allocates the host's total power draw or memory use to RAC.

## Audit scope and replication

The read-only inventory counted **98,575 archive rows** across **325 session identifiers**, including **35,962 superseded rows**. The remaining **62,613** were current by the archive flag. The estimated token sum of **44,162,822** includes old revisions. The separate structured store contained **439 memory rows and 41 relations**. A row count is not a count of unique facts. The two segment files totalled 104,390,697 bytes, excluding the index, WAL, snapshots and backups.

To repeat the check, record UTC, the server configuration, and aggregate counts from a read-only database view. Under one authorization scope run the same current-only query twice with six results and 300-character excerpts. Check ordered IDs and excerpts, then record the source tier, exactness and stage times. Treat any change in the underlying corpus as a potential confounder. The [observations file](verification/memory-observations.json) contains aggregate measurements only. No session content, personal identifiers, network coordinates, credentials or engine source are distributed.

The evidence combines live process placement, device counters, filesystem mounts, database aggregates, the serving generation descriptor, source review and two actual recall calls. No service was restarted, no cache was flushed, and no end-to-end RAC benchmark was rerun.
