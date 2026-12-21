# Independent analytic review: PASS

The frozen data `b8a88e120042149f63c7e0d57315cd4ed2083edfc04320c4213f0c5d1ea5a878` and primary verifier `90ca14cf23feabde4ba93b859cdfce3b75b4bd8da353b9525a7ba729c22aa5dd` were preserved. The separate [audit](analytic_independent_audit.py), source `60ad66f68973e3671bf13dbe939405b70b9c6bd6c64963ac5b1c6363b6e4a4dd`, passes in0.858 seconds. It imports only a pinned, owned independent flat-matrix implementation; it does not import the primary verifier.

All255 actual contraction matrices are reconstructed. Independent Gaussian determinants check every lower-rank minor,2,040 row-combination identities give the corresponding upper bounds, and the complete census is49 rank-four plus206 rank-six points. All49 tight image/radical annihilator identities are checked. The actual calibration is binary; it is not a classification over extensions.

The generic proof is sound over the stated arbitrary field, conditional on the lower bound `rank(T_v)>=d` for every nonzero input. If the inactive first factors had a kernel of dimension at least two, one active scalar functional would vanish at a nonzero vector in that kernel, leaving at most `d-1` terms in its slice. This proves the inactive first span is exactly `Ann(x)`.

If a nonzero vector annihilated all inactive opposite factors, its slice would use exactly the same `d` active slots, all nonzero and tight. The other active factor span would then be both `Ann(W_x)` and `Ann(W_v)`, so the radicals would coincide. Self-radical membership forces all active factors of the supposedly active opposite family to vanish at that vector too, a contradiction. This proves both inactive opposite spans are full. Signs from alternating permutations do not affect any rank or span statement.

No global optimality, eighteen-term limit, local restriction-rank table, radical-live count, FLAG exclusion or minimum-six assumption enters the generic argument. Zero and repeated inactive factors are retained. The theorem is a necessary span condition and supplies no new tensor-rank bound. Lean formalization remains pending.
