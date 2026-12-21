# The distinguished four-semisimple code20 branch is impossible

The certified ordinary rank remains **18–19**. The distinguished selected
code20 case with exactly four semisimple rank-four weight-six inputs is
excluded analytically. Together with the complete four-exception reduction,
this proves that a minimum-six selected family with no flag weight-six
input must have at least **five semisimple weight-six inputs**, for either
odd code class. The cases with five or more and the general weight-four /
weight-five branches remain open. No global minimum-six premise is assumed.

The [full proof](../../../proofs/sl3_F_2/code20_special_quad_completion18/README.md)
and [independent mathematical review](../../../proofs/sl3_F_2/code20_special_quad_completion18/INDEPENDENT_REVIEW.md)
passed. Sixteen explicit linear certificates force all projected regular
slot-product coefficients to one. The four resulting matrices have rank
two and combined row-space dimension three. The two unrestricted slot
products contribute one common alternating matrix of rank at most two.
Every physical realization must satisfy the same matrix invariants under
simultaneous congruence and any ordering of the four points.

The [complete host cover](../code20_special_quad_hosts18/REPORT.md) leaves
42 unordered physical configurations. There are exactly 652 alternating
six-by-six corrections of rank at most two. The
[independent certificate replay](../../../proofs/sl3_F_2/code20_special_quad_completion18/independent_audit.json)
checks all sixteen product certificates, all 4,096 outer-pair indices,
and all 652 nonzero determinant witnesses: 648 violate an individual
rank-two bound, and four violate the common row-space bound three. An
additional enumeration of all 32,768 alternating matrices independently
confirms the correction list. That audit took 0.163758 seconds.
Data SHA256: `d24f04c05bb1c51934d31c4b5488430b429c0dc58129c11f7b7fcb8081a2e0c6`.

Root independently rebuilt the product map and all four canonical matrices
and replayed every one of the 42 literal physical cases in
[the all-42 audit](../../../proofs/sl3_F_2/code20_special_quad_completion18/parent_all42_audit.json).
It ran from 2026-10-14T18:01:11.931146+00:00 to 2026-10-14T18:01:12.088383+00:00,
elapsed 0.157259 seconds. Across the 42 cases, all 168 otherwise
eligible rank-two corrections have combined row-space dimension four,
so none can realize the canonical three-dimensional space.

No SAT solver was used; CDCL variables/clauses and solver start/stop times
are not applicable. The
[independent static-certificate verifier](../../../proofs/sl3_F_2/code20_special_quad_completion18/independent_audit.py)
and [independent all-42 verifier](../../../proofs/sl3_F_2/code20_special_quad_completion18/parent_all42_audit.py)
are reproducible. Lean formalization and full classification composition
are pending. This closes one conditional branch; it neither establishes
rank nineteen nor extends the binary physical enumeration to the algebraic
closure.
