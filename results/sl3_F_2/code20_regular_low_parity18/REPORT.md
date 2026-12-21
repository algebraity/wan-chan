# A single additional regular low-six exception is impossible

The certified ordinary rank remains **18–19**. In the selected code20
branch containing the distinguished four possible rank-four low-six
inputs, exactly one additional regular-orbit low input cannot have
contraction rank four. This includes either a flag or a semisimple
additional point. It does not exclude other five-exception patterns and
does not assume that arbitrary families have minimum six.

The [analytic proof](../../../proofs/sl3_F_2/code20_regular_low_parity18/README.md)
and [independent review](../../../proofs/sl3_F_2/code20_regular_low_parity18/INDEPENDENT_REVIEW.md)
passed. Removing any one of the sixteen regular low inputs leaves every
opposite-factor domain unchanged. The projected six-column matrices have
rank five with the sole all-one dependence; full-column ranks are five
or six according to a linear map from the six-space to its common
covector two-plane. Alternation rules out a mixed five/six product of
rank five. Thus the rank-four low inputs are exactly the zeros of that
linear map on the canonical sixteen-point quadratic graph.

After combining the two equations, the zero indicator has degree at most
three in four binary variables. Its number of ones is even, excluding
exactly one zero. The [independent exact audit](../../../proofs/sl3_F_2/code20_regular_low_parity18/independent_audit.json)
checks all 288 domain equalities, all sixteen rank-five kernels and
4,096 graph maps; the observed zero counts are 0,2,4,6,8,10,16. The
polynomial parity proof establishes necessity without assuming those
finite counts. Independent verification took 0.093339 seconds.
Data SHA256: `9172df6ac4fd38b0f7eacb74a1bdfebe63416a7bef264f96357c36991fdf0956`.

No solver was used; CDCL variables/clauses and solver start/stop times
are not applicable. The
[independent verifier](../../../proofs/sl3_F_2/code20_regular_low_parity18/independent_audit.py)
is the reproducer. Lean formalization is pending. No global rank bound
or algebraic-closure extension is claimed.
