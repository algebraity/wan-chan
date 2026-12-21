# Independent review of T₇(2) RAM replay preparation

The [immutable preparation binding](agent4_preparation_binding.json) passed
independent code, exact-input, native-build and protocol checks. The
[read-only review checker](verify_preparation.py) reconstructed the actual
five-packet prefix and exercised only explicitly synthetic native cases.
No production T₇ replay ran, and no T₇ UNSAT or tensor-rank result is claimed.

[reconstruct.py](../../../code/T_7_2/reconstruct.py) checks the ordinary
truncated seven-by-seven-by-seven tensor, field two, rank-seventeen term bound
and 357 independent primary variables. It authenticates the recorded baseline
and implementation source commitments, reconstructs the original coefficient
circuit and checks its exact baseline hash. Every appended epoch is identified
by its public insertion receipt, applied packet digest, exact nine-field
literal certificate, canonical mathematical digest, accepted independent
binding, bound mathematical artifacts, formal-audit digest and generator
source digest. Variable allocations must continue from the preceding prefix;
all integer literals, counts and strengthened DIMACS digests are checked.
Private retained approved packet bytes can be compared additionally, but are
not needed to reconstruct the public mathematical originals.

The independent checker reconstructs the baseline directly from closed
integer formulas, without importing the emitter. It independently reads the
five exact public certificates and immutable packet bindings, then compares
all ordered clauses and every DIMACS byte with the production reconstruction
for every prefix. Public-only and retained-packet comparisons both passed:

| Epoch | Variables | Clauses |
| --- | ---: | ---: |
| 0 | 12,166 | 41,258 |
| 1 | 12,292 | 41,892 |
| 2 | 12,292 | 42,347 |
| 3 | 12,292 | 64,548 |
| 4 | 12,292 | 68,188 |
| 5 | 12,352 | 80,440 |

The epoch-five DIMACS SHA-256 is
`ca0675c297470518d8c9900257fae94735fd18ec2a903def767ed0e318b35629`.
Every earlier prefix's distinct digest is preserved in the binding.

The default reconstruction chooses an explicitly recorded decisive epoch
when present, rather than the latest appended prefix. It checks the selected
decisive counts as well as the relevant original receipts. An independent
memory-only copy with decisive epoch four correctly reconstructed the
68,188-clause prefix despite the later epoch-five allocation. This was a
selection test, not an actual UNSAT manifest or solver result. Invalid field,
tensor, dimensions, primary allocation, baseline digest, current counts and
negative epoch cases were rejected.

[build_replay.py](../../../code/T_7_2/build_replay.py) pins actual inputs before
two successful compiler commands, preserves their command records, rehashes
the inputs and records actual output binary digests. The independent review
physically matches every pinned source, both CaDiCaL headers, the actual
static library and both retained native binaries. The checker command compiles
only [rup_check.cpp](../../../code/C_6_2/rup_check.cpp), with no CaDiCaL library
link. The actual adapter command compiles
[T₆ replay_cadical.cpp](../../../code/T_6_2/replay_cadical.cpp) and links the
pinned static library. Source equality is not substituted for binary equality.
The actual successful build receipt, compiler version, original commands,
dependency hashes and separate binary hashes are committed in the binding.

[stream_verify.py](../../../code/T_7_2/stream_verify.py) requires a successful
actual build receipt and rechecks its native source/dependency and binary
hashes before running. It pins the runtime Python sources before the operation
and checks them again afterward. Its production branch accepts only manifest
status `UNSAT_VERIFIED`. Independent memory-only tests exercised the actual
entry function for `RUNNING`, `SAT_VERIFIED` and `UNSAT_UNVERIFIED`; each was
refused before any solver or checker launch. Process creation was blocked
throughout those refusal tests, and neither synthetic manifest files nor replay
reports were written.

The production branch uses the unchanged
[shared C₆ transport](../../../code/C_6_2/stream_verify.py). Authentic original
clauses are serialized into a memfd and sealed against writes, growth,
shrinkage and seal removal. The checker receives that sealed object and an
anonymous pipe as its proof stdin. The adapter receives only the pipe's write
descriptor for proof events and the original clauses through its ordinary
stdin. The parent closes its unused pipe endpoints. Explicit proof events
travel directly from adapter to checker and are never captured as a Python
output or stored on disk. Solver stderr is retained only as its length and
digest, because failing internal proof diagnostics can contain a clause.
The persisted checker diagnostics are fixed error messages, not clause dumps.

The native RUP checker canonicalizes each clause by sorting and removing
duplicate literals. Every original event must match the next authenticated
original clause in that same canonical sense. Derived clauses are checked by
assuming their negations and applying the indicated already accepted clauses
as unit-propagation steps until contradiction. A tautological proposed clause
is valid; otherwise a nonunit antecedent, unknown antecedent or absence of
contradiction rejects the derivation. This rule establishes each accepted
derived clause as a consequence of the original clauses. Deletions remove
clauses from the usable database. A saved restoration must equal a previously
saved accepted clause exactly, so it also preserves consequence soundness.

A result-twenty conclusion requires an accepted empty clause, full consumption
of the authenticated original list, and the end of the proof event stream.
Omitted originals and events after the conclusion are rejected. The adapter
disables factoring and aborts on unsupported RAT witnesses; the checker accepts
positive RUP antecedents only. Such unsupported or incomplete executions cannot
produce an accepted replay receipt. The T₆ adapter has zero seconds meaning
unlimited, with a terminator installed only for positive limits, and disables
its core dumps.

The wrapper records an accepted CNF replay only when the actual adapter exits
twenty, the independent checker exits zero, and its output names a checked
UNSAT conclusion. Its final artifact metadata correctly identifies the T₆
adapter source, removing the older C₆ adapter source attribution inherited
from the shared helper. The selected epoch, original input reconstruction,
actual build receipt and runtime/source hashes remain attached to the report.
The report explicitly makes no tensor-rank claim.

Independent native calibration passed ten cases: valid contradictory units,
unauthorized original, unknown hint, unproved empty clause, omitted original,
nonunit antecedent, missing checked empty clause, events after conclusion,
valid saved restoration and changed saved restoration. All synthetic event
strings were generated and consumed in memory. Actual memfd seals were read
back, attempted writes were rejected, and the tiny one-variable/two-clause
adapter roundtrip was observed using genuine anonymous pipe descriptors and
sealed originals. Both native binaries and all their build inputs were
rehash-checked after this calibration. These are synthetic protocol tests,
not a T₇ refutation.

From the repository root, reproduce the preparation review:

```sh
python3 -B proofs/T_7_2/ram_replay_verification/verify_preparation.py
```

To include the retained approved packet-byte comparison in the current
workspace, add `--packets .work/agent1/T_7_2/rank17_portfolio/packets`.
The published binding records the immutable five-packet receipts and the
observed search-manifest snapshot separately. The live status file is not
represented as a frozen mathematical artifact. A future production replay
must supply its own actual decisive-epoch receipt and matching native/source
commitments, followed by the separate complete ordinary-rank composition.
