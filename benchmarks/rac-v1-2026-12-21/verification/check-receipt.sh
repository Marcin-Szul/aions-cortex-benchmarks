#!/bin/sh
# Verifies the public receipt's digest, counters and successful results, NOT engine execution.
set -eu
cd "$(dirname "$0")"
log=prefab-rerun.txt
expected=380339c606a9f9ab22a5531e5ceae4f4a0ef5fca344842937b9eb8d27e97ca0a
if command -v sha256sum >/dev/null 2>&1; then
    actual=$(sha256sum "$log" | awk '{print $1}')
else
    actual=$(shasum -a 256 "$log" | awk '{print $1}')
fi
[ "$actual" = "$expected" ]
awk '
/^=== ARTIFACT: / { artifacts++ }
/^COMPILER_EXIT: 0$/ { compile++ }
/^TEST_EXIT: 0$/ { runs++ }
/^test result: ok\. [0-9]+ passed; 0 failed; 0 ignored; 0 measured; 0 filtered out;/ { suites++; total+=$4 }
/^test .* \.\.\. ok$/ { assertions++ }
END {
 if (artifacts!=5 || compile!=5 || runs!=5 || suites!=5 || total!=182 || assertions!=182) exit 1
 printf("Receipt integrity and counters verified: %d/%d passing named assertions, %d suites, %d successful compilations and %d test exits. A4 not executed in rerun. This is not an engine rerun.\n", assertions,total,suites,compile,runs)
}' "$log"
