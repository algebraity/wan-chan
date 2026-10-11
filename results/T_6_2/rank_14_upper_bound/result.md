# Checked ordinary rank upper bound fourteen for T_6(2)

**Result:** multiplication in F_2[x]/(x^6) has ordinary tensor rank at most
14. **Verification: Lean approved.** This record establishes an upper bound;
the rank-13 search is tracked [separately](../rank13/result.md).

The [explicit witness and complete coefficient proof](../../../proofs/T_6_2/rank_14_upper_bound/proof.md)
give fourteen triples in the increasing monomial basis (1,x,...,x^5).
The two input covectors are independent, and the third factor is the
actual output vector. The formula is an ordinary bilinear algorithm.

The formal theorem
`TanukiT62.Upper14.ordinary_rank_at_most_fourteen` supplies those fourteen
terms. Its accompanying `quotient_products` theorem identifies the formula
with multiplication in the genuine quotient by X^6. See
[Witness.lean](../../../lean/T_6_2/rank_14_upper_bound/Witness.lean),
[the semantic correspondence](../../../lean/T_6_2/rank_14_upper_bound/semantics.md),
and [the successful source/object audit](../../../lean/T_6_2/rank_14_upper_bound/verification.json).
All 216 coefficient identities are checked in actual ZMod 2 by the Lean
kernel; the concluding theorems use only standard `propext`,
`Classical.choice`, and `Quot.sound`.

## Timing and CDCL fields

All timestamps are UTC.

| Event | Timestamp |
|-------|-----------|
| Analytic witness import/derivation start | Not separately recorded |
| Earliest saved scratch verification completion | 2026-10-11T01:46:36.822304Z |
| Fresh public-source Lean check started | 2026-10-11T01:48:06.656517Z |
| Fresh public-source Lean check finished successfully | 2026-10-11T01:48:11.614978Z |
| Timed independent Python recheck started | 2026-10-11T02:14:45.571275Z |
| Timed independent Python recheck finished successfully | 2026-10-11T02:14:45.636348Z |
| Result record created | 2026-10-11T02:14:45.637112Z |

CDCL search start/stop, variables and clauses are **not applicable** to
this explicit upper-bound witness. This result used coefficient and product
verification, without a SAT solver. Missing analytic start time is recorded
as unknown rather than inferred from filesystem metadata.

## Provenance and reproduction

The literal formula was extracted from unconstrained entry 83 of Chengu
Wang's authenticated author certificate. The retained plaintext certificate
has SHA-256
`a7e9a66d7a03c5459cb7a818924e9ac716076bef5b6aecd1ca6bd57199389164`.
The source, retrieval hashes and MIT license are in
[references/T_6_2/wang_2026](../../../references/T_6_2/wang_2026/notes.md).
The checked literal coefficients are the proof of correctness; the external
certificate parser, generator and reported rank numbers are not premises.

Run `python3 proofs/T_6_2/rank_14_upper_bound/verify.py` from the repository.
The independent checker verifies every one of the 216 coefficients and all
4096 ordered input pairs by direct truncated convolution. Its timed
successful recheck and unchanged source/data hashes are retained in
[python_verification.json](python_verification.json).
Machine-readable result metadata is [result.json](result.json).

The public Lean source SHA-256 is
`b2ef8de5e7da8a95f64d34184e889e51dbc2355f54d92c3481c26a3a8dc4088d`.
The corresponding checked object SHA-256 is
`d1bfa0226c8afc8fe6a75c2b9d3fcdecf78b91ae17c9a76b61a77f3f71244989`.
The formal audit records Lean 4.34.1, pinned mathlib, the exact compiler
command and source hashes before and after checking.

The reviewed [literature interval is thirteen to fourteen](../literature_bounds/result.md).
Its lower endpoint is also now established by the repository's
[independently checked ordinary lower-bound proof](../rank_13_lower_bound/result.md),
distinct from this explicit upper formula. Exact rank remains unresolved.
