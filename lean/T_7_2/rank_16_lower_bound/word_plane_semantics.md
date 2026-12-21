# Word enumeration and actual point-plane bounds

[Covectors.lean](Covectors.lean) identifies the positive masks from 1 through
`2^n - 1` with all nonzero coordinate covectors. Its sum theorem transports
the abstract hyperplane sum to this exact finite enumeration; there is no
orbit census premise. [The accepted audit](covector_verification.json)
checks the complete ten-source project closure with one new kernel command.

[PointBounds.lean](PointBounds.lean) proves that mask XOR decodes to actual
vector addition, and that clipping a natural mask to seven bits leaves its
actual vector unchanged. Each positive point uses the previously checked
actual truncated-product contraction bound. The three nonzero points in
a plane are counted exactly, giving a universal plane-support lower bound
whenever the displayed integer inequality holds.
[The accepted audit](point_bounds_verification.json) checks its complete
fourteen-source closure with one new kernel command. Both audits retain
the exact before-command imported source/object tuples and rehash them
after compilation. Only the standard Lean axioms occur.

These are generic adapters for the [support certificate](../../../proofs/T_7_2/rank_16_lower_bound/proof.md).
They do not assert acceptance of its finite 200-node induction or a final
rank bound. That conclusion requires the actual map, containment and
leaf witnesses and the complete node-rule assembly.
