# Full-tensor SAT encoding: semantic specialization

`Main.lean` kernel-checks that the packed eight-slice table is the actual trace tensor `tau`; that every slice is symmetric; and that every nullspace vector used in a radical cut is nonzero and lies in the contraction kernel. These checks hold for every term count because the table operations do not depend on that count.

`tau_cnf_sat` proves that every exact positive-length decomposition has a model of `TC.encode (tauShape r) tauTable`. It includes all coefficient equations, term sorting, contraction floors and tight/near-tight radical cuts from `code/sat/check_centralizer.py`. It is valid at `r=18` without an ansatz or factor-distinctness requirement. `rank_tau_ge_of_unsat` explicitly requires a refutation and converts it to rank at least `r+1`. No refutation is assumed or supplied by this result.

The formalization compiled with Lean 4.34.1 and the pinned mathlib revision, using only standard axioms. `cnf18_comparison.json` records byte-identical Lean and Python DIMACS: 225,133 variables, 667,195 clauses, SHA-256 `a481a7e09218e6e3e31bfb5d6473f0629e9191c1da4abae60ec00d9a0992656f`.
