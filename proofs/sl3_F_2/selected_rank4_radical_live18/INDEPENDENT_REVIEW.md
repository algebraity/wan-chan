# Independent review of selected rank-four radical live bounds

The conditional theorem passes mathematical review and an independent finite
replay. The selected family must have weight at least seven on all forty-nine
actual rank-four inputs, and the full decomposition must have at most eighteen
terms. No unconditional rank bound follows.

The generic four-dimensional count is valid with zero and repeated factors.
The weight sum is eight times the live count. If the parity functional vanishes,
the sum-free set of weight-six inputs has size at most eight, giving a sum of
at least104. If parity is nonzero, the eight odd inputs contribute at least56;
the seven nonzero inputs in its kernel contribute at least48, again giving104.
Since the sum is8L, L is at least thirteen. Equality forces, respectively, an
eight-element sum-free set in F2^4 or a four-element sum-free set in a
three-dimensional kernel. A half-size sum-free set is an affine hyperplane:
translations by its elements exchange it with its complement, and translations
by their pairwise sums preserve it. Both equality cases contain four distinct
weight-six inputs with XOR zero. Thus absence of such a quadruple raises the
live floor to fourteen.

The selected high-weight premise implies minimum six directly from the actual
contraction ranks. A six-triple would consist entirely of rank-six inputs and
make its physical pencil nine-live. The inherited pencil floors exclude all
5614 nonspecial rank-six-only pencils; the remaining eight pencils are exactly
the plane65 planes, whose points have weight at least eight. Hence the no-triple
premise used in the counting argument follows without code classification.

[independent_audit.py](independent_audit.py) reconstructs all3x3 trace-zero
matrices and computes their centralizers directly, importing no analytic
verifier. It independently checks nonsingularity of the trace Gram matrix,
which identifies these centralizers with the contraction radicals. All49
recorded radicals and their basis spans agree. Their rank-six point sets have
size six for the21 flag radicals and five for the28 semisimple radicals. All455
four-subsets fail the XOR-zero test. The audit also reconstructs every generic
sum-free equality case and independently matches the complete10795-pencil
table, including all5622 rank-six-only pencils and the eight special exceptions.
The frozen data hash is
`75d7739539dbd4cbd78de13144bcd875bcec4303625d2b3d68ecf58c23fea15d`.
The replay passes in about one second and writes [independent_audit.json](independent_audit.json).

The cross-family consequences also pass review. For a flag input, the existing
restriction lower bound is13. Selected weight at least seven makes
13+weight>18, so the stronger minimal-live lemma gives both opposite families
live at least fourteen. A weight-five occurrence in either opposite family has
a rank-four five-term slice. The near-tight defect lemma makes all five active
columns annihilate the radical in one of the other two families; that family
would be at most thirteen-live. Both choices contradict the available
fourteen-live bounds. This excludes opposite flag weight five, while allowing
opposite tight weight four.

For a semisimple input the restriction lower bound is12. Opposite weight five
must choose the third family, giving its live count exactly thirteen. The five
selected active columns cannot all annihilate the radical, since the selected
family has at most four radical-zero slots. The rank-four contraction image
lies in their span and in Ann(W); a nonzero radical restriction supplies an
additional dimension, so these five columns are independent. This is a
necessary escape structure, not a contradiction.

The inherited pencil, plane65, centralizer and near-tight bounds remain premises;
this replay does not recertify their proof histories. Formal composition and
solver admission remain with Agent3 and Agent1. The distinction between an
actual full-decomposition live floor and the intrinsic rank of a restricted
tensor is preserved throughout.
