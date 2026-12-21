# Separate mathematical review of the cross-radical diagonal lemma

I read the complete proof-only README with SHA256
`5e303b044a614997766372a6c8eacad41d3d14cdeda1505439cbacc04c721673`.
This report is bound to that exact version. The mathematical argument
passes at its stated local scope. No clean source, finite receipt, actual
Lean theorem, H10 exclusion or global rank conclusion is authenticated by
this report.

The canonical trace-zero block centralizer is isomorphic as a Lie algebra
to Mat2 by A maps to diag(A,tr A). Its center is the scalar line, which
maps to span(x) in characteristic two. The off-block complement is exactly
the image of ad_x, and ad_x acts as the identity there. Thus the displayed
direct sum and Lie closure justify separating the two polarized terms.
For any linear diagonal-commuting map, evaluation at x puts f(x) in W;
polarization then puts f(x) in its center. If the target is a linear space
not containing x, this forces f(x)=0 and excludes injectivity. No generic
position or dimension assumption on that target is required. The argument
also proves the stated local characteristic-two field version.

The trace nondegeneracy argument on sl3 is correct in characteristic two:
the orthogonal complement in Mat3 is the scalar line, whose intersection
with trace-zero matrices is zero because tr(I3)=1. This concerns the
actual trace pairing; it does not identify that form with coordinate-dot
evaluation without a Gram matrix.

The conditional ten-slot application keeps a single original first map.
Its rank six leaves a four-dimensional kernel. Each rank-four restricted
evaluation map is injective and has image in that kernel, hence both have
exactly the same image. Their inverse composition defines one linear
isomorphism f, with the required equality for every original H slot.
The actual H-only cross block and the old zero product give the diagonal
vanishing using b_h(u)^2=b_h(u). That last step is specific to F2; the
README correctly refrains from extending the tensor-rank application to
other characteristic-two fields.

The finite requirements are appropriately separated from the proof. A
coordinate calibration must check that every kernel map kills x, rather
than asserting that every kernel map is zero. All noncommuting SEM
targets must be covered, not only the fifteen targets in the pending
H10/J3 source-weight-five branch. The reorientation application still has
to derive the same original H set, both full restriction ranks, both zero
products and the I/G cross-block vanishings; the local lemma supplies none
of those hypotheses.

The reviewer developed the coupled H10 reorientation independently of
this local proof, while the parent supplied the direct-sum/center
obstruction. This is a separate complete mathematical read of the
parent's specification, not a claim of independent discovery or of an
independent finite reconstruction.
