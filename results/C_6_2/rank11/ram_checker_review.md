# Independent manual review of the RAM proof replay

Agent 4 reviewed the replay and count encodings on 2026-10-11 UTC, recording
this snapshot at 00:11:25 UTC. This is a manual source review and synthetic
checker calibration, not a decisive rank-eleven UNSAT calculation or a Lean
formalization of the C++ checker. No CaDiCaL process was started by this review,
and no raw proof events were written to disk.

## Reviewed sources and boundaries

The reviewed implementation is
[rup_check.cpp](../../../code/C_6_2/rup_check.cpp),
[replay_cadical.cpp](../../../code/C_6_2/replay_cadical.cpp),
[stream_verify.py](../../../code/C_6_2/stream_verify.py), and
[cardinality.py](../../../code/C_6_2/cardinality.py).
The formula source, constraint generators and
[packet reproduction script](../../../code/C_6_2/reproduce_constraints.py)
were also read to assess their interfaces.

No false-UNSAT acceptance path was found in the forward RUP algorithm.
The checks establish unsatisfiability of the exact supplied CNF. Concluding
a tensor-rank lower bound additionally requires the reviewed tensor encoding
and a checked mathematical justification for every added constraint packet.
Approval flags and existence of Lean files alone do not provide that bridge.
The final replay must use regenerated packets whose hashes match the retained
manifest, together with the completed Lean and semantic audits.

## Soundness checks

1. Python serializes the authentic original clause list into a Linux memfd
   and applies seals against writing, growing, shrinking and changing seals.
   Only the checker receives that descriptor. Each original-clause event must
   equal the next authentic clause after sorting and deduplicating literals;
   this normalization preserves clause semantics. Conclusion requires EOF in
   the authentic clause stream, excluding omitted original clauses.
2. A derived clause is accepted only after falsifying its literals and
   propagating known positive-ID active antecedents to a contradiction.
   Antecedents with several unassigned literals are rejected. A proposed
   tautology is correctly accepted as valid, but cannot establish an empty
   clause without an actual contradiction. Unsupported RAT/extension events
   are excluded by the replay interface and checker.
3. Saving a clause copies an active, previously validated clause. Restoration
   requires identical saved contents. Deletions and restoration therefore
   preserve the invariant that every admitted clause follows from the original
   CNF. A checked empty clause establishes unsatisfiability permanently, even
   if that clause is later deleted from the active database.
4. The checker accepts an UNSAT conclusion only after a validated empty
   clause, complete original-clause consumption and EOF immediately following
   the conclusion. The Python replay additionally requires solver status 20,
   checker exit status zero and the checker's UNSAT marker. A timeout, partial
   stream, missing conclusion or malformed stream cannot meet these conditions.
5. The proof tracer writes directly to an anonymous pipe read by the separate
   checker executable, which links no CaDiCaL code. Python captures statistics
   and diagnostics rather than the proof descriptor. Retained records contain
   counts and artifact/formula hashes.

## Failure-path storage finding and correction

The initial replay report retained raw solver stderr. CaDiCaL's linked
`src/lratchecker.cpp` prints clause literals when a derived-clause,
deletion or restoration check fails. Such a failed replay could therefore
have persisted proof-clause bytes in its JSON diagnostic field.

Agent 1 corrected the replay report to retain only stderr byte count and
SHA-256, and applied the same separation to future search controllers. The
corrected replay source also sets its core-file resource limit to zero before
constructing the solver. Agent 1 reported zero core-file limits for all active
workers and no proof-checking errors in their existing logs. This review did
not restart or modify those workers. The checker itself emits fixed diagnostic
categories, without clause vectors, on rejection.

## Additional independent synthetic checks

Each synthetic stream was generated in memory, sent to the existing checker
through stdin, and authenticated against a sealed memfd. The only retained
outputs below are test names and observed acceptance status. The existing
[calibration](ram_checker_calibration.json) additionally covers unauthorized
originals, unknown antecedents, unproved empty clauses and omitted originals.

| Case | Expected | Observed output |
|---|---|---|
| Nonunit antecedent | Reject | `PASS reject` |
| Tautology used to claim empty clause | Reject | `PASS reject` |
| Save, delete, restore authentic original | Accept | `PASS accept` |
| Save, delete, restore RUP-derived clause | Accept | `PASS accept` |
| Restoration with changed contents | Reject | `PASS reject` |
| Checked empty clause subsequently deleted | Accept | `PASS accept` |
| Events after conclusion | Reject | `PASS reject` |
| Proof stream without conclusion | Reject | `PASS reject` |
| Authentic original empty clause | Accept | `PASS accept` |

All nine cases passed. Acceptance cases used contradictory authentic inputs;
rejection cases exercised the stated guards. Passing these finite checks
supports the source review and does not prove absence of every implementation
bug. Compiler, runtime and operating-system behavior remain part of the
implementation trust boundary.

## Support-count encoding review

For each six-bit first-input word, the 64 membership clauses force its new
indicator to be true exactly at masks 21, 42 and 63. These three masks are the
nonzero first-input forms supported on the two-dimensional CRT factor. On an
already proved pure allowed word, the opposite indicator is exactly membership
in the four-dimensional factor.

The `at_least` generator adds every disjunction on `n-k+1` positions. Those
clauses hold exactly when at least `k` literals are true: fewer than `k`
true literals leave `n-k+1` false positions, and otherwise every such set
contains a true literal. For eleven distinct indicator variables, the packet
contains 704 membership clauses, 55 clauses requiring at least three true
indicators, and 165 clauses requiring at least nine false indicators: 924
clauses and eleven fresh variables after the existing sorting allocation.

The encoding is exact, but its two count bounds become admissible only after
the checked local lower bounds and CRT restriction/projection proof establish
them for every hypothetical rank-eleven formula. That mathematical chain was
still awaiting final integration and verification when this review was saved.

## Snapshot hashes

| Artifact | SHA-256 |
|---|---|
| `code/C_6_2/rup_check.cpp` | `a03b389a57b486bb5d03ed810d12195b9dc23e14ba0081d153a9d4e70e7b35e1` |
| `code/C_6_2/replay_cadical.cpp` | `c79ce136030fa1ab0918367273d58e27a0f15b4bdf43857bd318dc080581fe6e` |
| `code/C_6_2/stream_verify.py` | `197f1977f2d10de74b0c5f0f343d6e766855208b84de0f44f6893dc24d8ae663` |
| `code/C_6_2/cardinality.py` | `fdf0ce5cde90143a598adacf31244f1d082b83bfd33a417ebd0992e5006e84d6` |
| Synthetic-check executable `.work/agent1/rup_check` | `65f11a908551e981abcbbf38fed627eb30d85019bf929c612ad89754144d351d` |

Later source changes require comparing this snapshot with the final retained
verification artifacts before describing this review as covering them.
