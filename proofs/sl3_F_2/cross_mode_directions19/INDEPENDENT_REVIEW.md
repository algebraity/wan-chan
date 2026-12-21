# Independent review of the length-nineteen extension

The proof is sound for arbitrary ordinary decompositions with at most 19
terms, including zero and repeated factors. It requires only the existing
tight and near-tight radical lemmas, the actual trace tensor's symmetry and
alternation, and the elementary lower bound four for every nonzero slice.
It does not use the newly certified global lower bound 18.

Two tight weight-six groups at x are disjoint because x lies in the slice
radical. The third group's size is six or seven. In the seven case, the
near-tight choice forces one of the first two families to vanish on the
radical at 13 distinct slots, leaving at most six live restrictions. Its
evaluations at the three nonzero points of the two-dimensional radical
have weights at least 6,4,4. Their sum is twice the number of live factors,
so at least seven factors must be live. This is a contradiction. The
two-dimensional evaluation identity applies to zero restricted factors
as well: they contribute zero, and each nonzero binary linear functional
on a two-dimensional space has weight two on its three nonzero points.

In the six case, all three groups are tight and occupy 18 distinct slots.
For each family, tightness makes it vanish on the radical in the two
opposite groups. At y and x+y its evaluations in its own six-group are
complementary. The possible nineteenth factor evaluates equally at those
two points since it vanishes at x. Hence each family's two weights sum to
6 plus twice its slack-factor evaluation at y. The two nonzero slice
floors require a sum of at least eight. This forces one slack slot and
all three of its evaluations at y to equal one. All other products in
the diagonal tensor evaluation vanish by tightness, so the decomposition
would give τ(y,y,y)=1. The actual commutator gives τ(y,y,y)=0. No exceptional
zero-factor case escapes this argument.

There are exactly 206 actual rank-six directions. A nontrivial radical
direction y always exists since their radicals have dimension two and
contain x. The existing frozen witness table supplies explicit y and
x+y for all 206, with nonzero contraction ranks at least four. The
separate independent audit checks this using actual packed 3×3 matrix
arithmetic and exhaustive binary spans, and checks all 512 trace
coefficients and all 618 pair inequalities on the 18 known 19-term
family/mode controls.

The conclusion yields the same 618 clauses proposed for length 18, with
the stronger allowed length 19. It supplies no numerical lower bound
20 and no algebraic-closure statement. The binary plane-weight identity
and complementary evaluations are essential. Finite Lean specialization
and packet admission remain pending.
