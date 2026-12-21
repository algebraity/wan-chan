# Independent empty-clause counterexample for the external LRAT checker

The checked-in `code/sat/drat-trim/lrat-check` executable and an independent
fresh build of its current source both falsely accept an empty-clause derivation
for a satisfiable formula. The strict independent live RUP checker rejects it.
This is a concrete external-checker soundness flaw. It does not invalidate an
independently Lean-verified certificate or change the tensor bound by itself.

## Formula and the supplied control

The formula has three variables and the four clauses, in order,

    (1 or 2), (-1), (2), (3).

The assignment `[-1,2,3]` satisfies every clause. Exhaustively checking all eight
assignments gives exactly this one satisfying model.

The tiny counterexample is generated in memory by
[checker_empty_clause_counterexample.py](checker_empty_clause_counterexample.py).
Its first addition validly derives unit2 from clauses2 and1, then deletes1.
Its second addition validly rederives unit2 from the first addition and deletes
that earlier derived unit. Its final empty-clause step supplies the two remaining
copies of unit2 as hints. They cause no conflict. The supplied five-line control
nonetheless receives exit0 and `c VERIFIED` from both external executables.

The valid additions/deletions alone pass the strict live checker as a completed
SAT event stream. Adding the invalid final empty clause changes its result to
exit1 and `c REJECTED: RUP failed`. This isolates the failed semantic step rather
than an ID, deletion or translation mismatch.

## A smaller control and the source cause

On the same satisfiable formula, a single generated addition of an empty clause
with no hints is also accepted. Thus the issue does not depend on the deletion
sequence or the duplicate-unit warning. A third control supplies the mutually
consistent unit hints `-1,2,3` for an empty clause; it too is falsely accepted.
The strict live checker rejects all three.

The cause is visible in [checkClause](../../../code/sat/drat-trim/lrat-check.c:135).
For an empty candidate its first literal is the terminator0, so `pivot=0`.
If hint processing ends without a conflict, the no-RAT path consults
`intro[pivot ^ 1]`, which is `intro[1]`. That entry was initialized to zero and
cannot be set by a nonzero literal: `convertLit` gives values at least2.
The branch returns success for `start==0` despite the absence of a conflict.
The intended failure line is commented out. Finally the main loop treats the
accepted length-zero clause as a checked empty clause and prints `c VERIFIED`.

Vacuous RAT reasoning can apply to a nonempty clause with a fresh pivot; an
empty clause has no pivot and cannot use it. The required empty-clause condition
is an actual propagation conflict. A minimal conceptual fix would reject a
zero-length candidate whenever the redundancy call did not return conflict.
This review does not modify the external source or executable.

## Positive control and reproducibility

A genuine unsatisfiable formula consisting of unit1 and unit-1, with the valid
empty-clause hint chain1 then2, passes both external executables and the strict
checker. All controls use anonymous `memfd` formulas and proof bytes sent over
stdin. No CNF, LRAT, solver history or proof-event file is stored on disk, and
no SAT solver is called. The literal tiny-control generator is ordinary code;
the saved JSON contains hashes, checker logs and control outcomes only.

The independent replay ran from `2026-10-14T18:56:17.037835+00:00` through
`2026-10-14T18:56:17.637977+00:00`, taking0.601453 seconds. Its full report is
[checker_empty_clause_audit.json](checker_empty_clause_audit.json).
Generator SHA256 is
`56456d925e3bf9942a54d379cdf7ed2a44684e15f8c1b80b72c10c9052bb03a4`.
The external source SHA256 is
`bf07c2ac96b9035da1ebcc578cb95e956a2b795629d613154cdb307f8a8f4a95`;
the checked-in executable SHA256 is
`ee46a002bb144cb73a97747b0c4f920ed576e55a650f8332dafb762f6aec4a1b`.
The independent rebuilt executable is retained only in scratch `.work` and its
hash is recorded in the report. Strict live source and executable hashes are
also recorded there.

## Consequence for verification gates

External `lrat-check` success is insufficient to establish UNSAT. A positive
LRAT gate must independently authenticate clauses/IDs, require every hinted
propagation to be valid, and require an actual conflict before accepting the
empty clause. The existing strict live checker does reject this counterexample.
For normalized ordinary LRAT, a separate strict positive replay plus the
required Lean certificate check is the intended replacement verification gate.
The normalizer is a translator and cannot compensate for an unsound checker.

Existing lower18 certificates have separate Lean verification. This audit makes
no inference about those proofs from the external-checker defect. Parent Agent1
owns admission/workflow changes and Agent3 owns Lean rejection/composition.
The certified ordinary tensor interval is not changed here.
