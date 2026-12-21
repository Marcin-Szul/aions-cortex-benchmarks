# What the rat cortex contributed to RAC v1

[Evidence dossier](README.md) · [CPU and memory](CPU-AND-MEMORY.md) · [Architecture](ARCHITECTURE.md)

21 December 2026 · Research provenance

## From a biological observation to a software choice

The engineering question was whether a small, sparsely connected network could propose useful candidates while an independent process checks them. The earlier AIONS prototype implements a wiring profile called `rat`. The name identifies a set of graph-generation parameters. A run with this profile says nothing about how a living rat would answer the task.

The project plan of 18 December (F4-bio), the F5 design contract and the archived wiring implementation agree on the use of generated connections. The code review found an excitatory fraction of 85% and a local excitatory-to-excitatory connection probability of 10% in that profile. These are two different quantities. The first describes how units are assigned roles. The second describes how often a possible directed edge is chosen between two excitatory units. Neither number is a universal biological constant.

The prototype groups units into columns, distinguishes excitatory and inhibitory effects and allows sparse connections between columns. The 21 December RAC consolidation maps related exploratory components to the regulation, observation and planning modules. Whether the complete profile runs in a specific integrated RAC binary requires a version-matched execution trace.

## Which research was consulted?

| Source | What it provides | Relevance and limits |
|---|---|---|
| [Markram et al., Cell, 2015](https://pubmed.ncbi.nlm.nih.gov/26451489/) | A juvenile rat cortical microcircuit reconstructed with about 31,000 neurons and 37 million synapses. | Motivated the study of local circuit organization. A cortical microcircuit represents a small volume of tissue. |
| [Blue Brain, Zenodo 7930276](https://doi.org/10.5281/zenodo.7930276) | A larger model of non-barrel somatosensory cortex with over four million modeled neurons. The cited deposit releases a subset of 211,712 neurons. | Model size and downloadable subset must be distinguished. The AIONS plan explicitly excludes importing raw Blue Brain data. |
| [NeuroMorpho.Org](https://neuromorpho.org/) | Digital reconstructions of neuron and glial morphology. | Useful for anatomical context. A cell shape alone cannot specify a functional network. |
| [CRCNS hippocampal recordings](https://crcns.org/data-sets/hc) | Multiple experiments, species and recording modalities. | Relevant to memory research. No training on a specific recording was established in the reviewed project records. |

The project record describes a memory key pointing to a larger stored record. [Teyler and DiScenna's hippocampal indexing theory](https://pubmed.ncbi.nlm.nih.gov/3008780/) provides a conceptual analogy. The software index does not reproduce hippocampal physiology.

## Has anyone simulated an entire rat brain?

Whole-brain simulations exist at an aggregate level. For example, [Stenroos et al., eLife](https://elifesciences.org/articles/90318) combined awake-rat recordings and a whole-brain model to study responses during absence seizures. The model represents population dynamics. The detailed Blue Brain reconstructions above instead resolve individual cells in a limited region. None of these sources demonstrates a complete, experimentally validated neuron-by-neuron emulation of an individual rat.

## How to test the value of the wiring

Compare the archived profile against a shuffled graph preserving unit count, excitatory fraction and degree distribution. Keep the training examples, memory snapshot, candidate budget and verifier fixed. Pair runs by seed and use previously unseen tasks. Report candidate diversity, first-choice accuracy, final verified accuracy, latency and joules per correct answer. Track abstentions separately. A change in candidate ordering without higher verified accuracy would show a change in search behaviour only.

This note links to the source repositories and papers. It includes no third-party datasets, proprietary source or new benchmark results. Reuse of any external data requires checking the terms of the specific release.
