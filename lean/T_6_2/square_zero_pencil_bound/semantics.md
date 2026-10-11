# Ordinary square-zero pencil bound

**Status: CHECKED.** [Pencil.lean](Pencil.lean) passed Lean 4.34.1 with pinned
mathlib revision `d13f23b723b8a846827a245b89c10fc7d3f11612`.
The unchanged source/object hashes, commands, timestamps and axiom output are in
[verification.json](verification.json). The printed closed theorems depend
only on standard `propext`, `Classical.choice`, and `Quot.sound`; no admitted
lemma, custom axiom, native decision oracle, or reported literature bound is used.
The matching analytical argument is
[proof.md](../../../proofs/T_6_2/square_zero_pencil_bound/proof.md).

This file first proves a target-independent statement over the actual field
F2=ZMod2. For an arbitrary finite-dimensional F2-vector space V, an arbitrary
linear operator A, and a linear operator N with N composed with itself zero,
`three_rank_bound` proves

    dim(V) + rank(N) <= rank(A) + rank(I+A) + rank(I+N+A).

The proof establishes the complete kernel dimension inequality. It sets
K0=ker(A), K1=ker(I+A), K2=ker(I+N+A), X=K1 intersect K2, and
Y=K0 intersect (K1+K2). Both X and Y lie in ker(N), and their intersection
is zero. Dimension formulas for subspace sums and rank-nullity give the
claimed rank bound. In particular, no assumption about a smallest unit
contraction or the behavior of an individual summand is required.

`three_matrix_rank_bound` transfers that result to actual n by n field
matrices through Mathlib's matrix-to-linear-map equivalence. Matrix products,
identity matrices, rank and square-zero equations have their ordinary
linear-algebra meanings, including dimensions zero.

`pencil_active_bound` accepts an ordinary decomposition of the two slices I
and I+N: arbitrary scalar evaluations a_s,b_s of the first forms, arbitrary
independent second forms v_s, and output vectors w_s. It concludes that at
least n+rank(N) summands have a_s nonzero or b_s nonzero. The three nonzero
binary evaluation types (1,0), (0,1), (1,1) are grouped into rank-one sums
X,Y,Z. The slices give X=I+Z and Y=I+N+Z; the operator inequality then
bounds the total number of active positions, using actual matrix product
factorizations. Zero, repeated and dependent terms are allowed.

The result is generic. Applying it to a truncated multiplication plane also
requires separately checked slice identities, an actual square-zero matrix,
and a certified lower rank for that matrix. Those native facts belong to the
separate ker(a2) proof chain; this file alone claims no tensor-rank lower bound
for that restriction or for T6.
