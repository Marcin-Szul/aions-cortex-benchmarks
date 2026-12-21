# Verify or reproduce this dossier

[Return to dossier](README.md) · [Evidence registry](EVIDENCE.md) · [Independent evaluation protocol](EVALUATION-PROTOCOL.md)

## Public, immediately reproducible checks

Download the ZIP from the dossier directory on GitHub, extract it, then run from the extracted folder:

```sh
sha256sum -c SHA256SUMS
sh verification/check-receipt.sh
```

On macOS use `shasum -a 256 -c SHA256SUMS` for the first check. The script checks the observed log digest, all five compile/test exit counts and the passing assertion total. A passing verifier establishes the consistency and integrity of the delivered evidence bytes, not that a reader has executed or authenticated the closed engine. No external dependencies or network calls are used by the verifier. The manifest excludes itself (and the archive containing it).

For a reviewer without shell access, inspect the [five observed runs](verification/prefab-rerun.txt) and [results JSON](verification/results.json). If you find an inconsistency, cite the exact artifact, digest, test name and line. An inaccessible source is not a failed assertion. For independent execution, obtain permission to access the source artifacts rather than treating a public hash as executable code.

## Authorized independent reproduction

The repository does not distribute proprietary engine source. An authorized reviewer should request the six original files by the names and SHA-256 in [EVIDENCE.md](EVIDENCE.md). Locate matching originals and verify digests before execution. Use an isolated offline environment, no production services or credentials, instead of the live lab. Use the documented compilers or record the differences. Review code before executing any supplied file.

The freshly observed command shape for each of the five files was:

```sh
work=$(mktemp -d)
rustc --edition 2021 --test -D warnings "$SOURCE" -o "$work/test"
"$work/test" --test-threads=1
```

Only execute authorized, reviewed source. Preserve the input SHA-256, compiler version, UTC, full stdout/stderr, compile and run exit status, all test names/results and any exclusions. Because the source is closed, this is an invitation to controlled source-access reproduction—not a claim that the complete end-to-end engine is publicly runnable. The audit attempted no A4 compile or run; the historical 30 successful tests are documented.

## Third-party challenge format

Record an issue with: snapshot/commit, original hash, test name or formal property, environment/compiler, exact invocation, expected predicate, actual result, and minimal trace or counterexample. Specify whether it is ACCESS_BLOCKED, SETUP_FAILURE, COMPILE_FAILURE, TEST_FAILURE, ACCEPTANCE_FAILURE, or independent PASS. The six-competency benchmark separately requires the frozen task and scoring protocols; an engineering result must not be mislabelled a cognitive score.

We welcome independent reviewers. Challenge the actual mathematics or the same six criteria under a preregistered evaluation; do not treat project identity, machine access problems or lack of a particular vendor's endorsement as invalidating recorded results.

## Memory observations

[Live memory map and CBMS read path](MEMORY-SYSTEMS.md) · [Recall measurements](verification/memory-observations.json)

Check that current plus superseded rows equals the archive total and that the segment lengths sum to the stated payload bytes. Count L2 and L3 labels in each call. The aggregate record cannot independently authenticate private content or reproduce a historical cache state. The engine receipt script covers the original component tests only.
