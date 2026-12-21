# 3D restriction-certificate interface

The existing `Sl3Rank/Sub3.lean` supplies the restriction identity, rank monotonicity, automorphism transport and all-family live-count interpretation. It has been rechecked with pinned Lean 4.34.1.

`Main.lean` kernel-checks all 23 records of `sub3Recs`: the target bound is at least 2; each mode-0 slice is symmetric; each nullspace vector used by the encoder is a nonzero kernel vector; and the packed tensor table is exactly the stated concise restriction of `tau`. `sub3_bound_of_unsat` proves the restriction bound for a listed record, with the exact new `TC.encode` refutation as an explicit remaining hypothesis. It uses only standard axioms.

`cnf_comparison.json` records byte-identical Lean/Python CNFs for all 23 records. Python uses `check_centralizer.encode(subspace3_rank_lib.restricted(B))` with `TERMS=R−1`. The archived `subspace3_ranks.json` CNF hashes use a different encoder and do not certify these new formulas. The fresh RAM-only refutations must be checked separately before the stated rank bounds are admitted.
