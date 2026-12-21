# Opposite point-weight refinement at a semisimple six-active slice

The certified ordinary rank remains **18–19**. Suppose a selected odd-code
family is six-active at a semisimple rank-four point, and the opposite
family B is exactly twelve-live on its radical. Then B has point weight at
least five. B point weight five forces C point weight six and radical-live
count thirteen. C point weight five forces B point weight at least six.
Two of the four selected-code anchors already force B point weight at least
six. No other family's global minimum-six premise is assumed.

The [full proof](../../../proofs/sl3_F_2/semisimple_six_opposite_point5_cover18/README.md)
and [independent analytic review](../../../proofs/sl3_F_2/semisimple_six_opposite_point5_cover18/ANALYTIC_REVIEW.md)
passed. The complete finite cover checks all 94 candidate radicals and
74,448 five-slot subsets. It retains eighteen possible B5 supports across
the other two anchors, and finds no joint B5/C5 case. The
[finite verification](../../../proofs/sl3_F_2/semisimple_six_opposite_point5_cover18/verification.json)
took 0.048595 seconds; the
[independent audit](../../../proofs/sl3_F_2/semisimple_six_opposite_point5_cover18/analytic_review.json)
rechecks full Gaussian ranks and all sixteen points of each radical.
Data SHA256: `b9405de86af4984f7c373dade6d8f45614781a5a94d03679fdcf2a21c087d0e7`.

No solver was called, so CDCL variables/clauses and start/stop times are not
applicable. The [finite verifier](../../../proofs/sl3_F_2/semisimple_six_opposite_point5_cover18/verify.py)
and [independent replay](../../../proofs/sl3_F_2/semisimple_six_opposite_point5_cover18/analytic_review.py)
are reproducible. Lean composition is pending. These are conditional
necessary profiles; they do not close the remaining anchors or rank18.
