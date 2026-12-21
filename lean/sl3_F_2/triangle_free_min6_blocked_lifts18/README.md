# Exact normalized lift completeness queries

`Main.encode_sat` proves that every `Valid` normalized lift outside the frozen 168 rows of its residual type satisfies the exact blocked CNF. `Main.listed_of_unsat` discharges the finite cover when both UNSAT premises are supplied.

The encoder matches every byte of the frozen Python formulas: type zero has 1122 variables and 9867 clauses, SHA256 `3283b8ccc0d3cb6b53e4d1f260ac9513816b09735fac2743ff0c02f4f5dd15ef`; type one has 1144 variables and 10081 clauses, SHA256 `9363d38afbfbc38c00c16de01eec36167bbb8c708753e075896bd8b6d56986d0`. Nonzero, strict numeric order, both directions of all exact-count flags, triple exclusions, oddness and raw blocking clauses are proved under their intended auxiliary values. The metadata keys used for exact-count definitions describe intended Boolean values; the emitted DIMACS still has only the original 35 free lift bits and the stated auxiliary allocation.

All repository model and reduction theorems use only `propext`, `Classical.choice` and `Quot.sound`. The RAM theorem `Sl3Rank.RamBlockedLifts18.normalized_lifts` composes the full-support minimum-six/no-six-triple normalization with the two retained refutations. Each 30-second kernel replay timed out; native replay passed. Its qualified trust adds exactly three named native checking premises: the earlier affine-cap certificate and the two blocked-lift certificates. See `verification.json` for exact handles, hashes, attempts, theorem artifacts and axiom names.

Proof histories, generated certificate sources and compiled artifacts remain in RAM. The reproducer is `code/sl3_F_2/verify_blocked_lifts18_lean_ram.py`. The strict static replay reported separately by the parent is additional verification; the legacy external checker is not relied upon as a formal premise.

The normalized 336-lift cover is complete. The 336-to-two coordinate/GL8 composition and actual tensor low-direction theorem remain pending. No new production packet or rank-nineteen claim is made here.
