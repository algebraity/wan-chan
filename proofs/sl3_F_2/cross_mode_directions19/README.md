# Two rank-six tight modes are impossible even at length nineteen

For any ordinary decomposition of the actual sl3(F2) trace tensor with at most nineteen terms, at any contraction-rank-six direction x, at most one of the three factor families has weight six. In particular each pair of mode weights sums to at least thirteen. This strengthens the earlier length-eighteen result and uses no centralizer tensor-rank bound, pencil rank certificate, three-dimensional restriction certificate, factor distinctness or nonzero-factor premise.

We use the established tight- and near-tight-slice radical lemmas, alternation and symmetry of τ, the elementary contraction rank at least four at every nonzero direction, and binary evaluations. Let R=ker τ(x,−,−). It has dimension two and contains x. Choose y∈R outside {0,x}, and let z=x+y. Both y and z are nonzero.

## The third mode cannot be near-tight

Suppose the A and B family weights at x both equal six. Let G_A and G_B be their six active slots. Tightness of mode A makes B,C vanish on R at every G_A slot; tightness of B makes A,C vanish on R at every G_B slot. Since x∈R, G_A and G_B are disjoint. The C-active group is disjoint from both, so its size is at most seven, and matrix rank makes it at least six.

If C has seven active slots, its rank-six slice is near-tight. Either all seven active A factors vanish on R or all seven active B factors vanish on R. In the first alternative A also vanishes on R at the six G_B slots; in the second B also vanishes on R at the six G_A slots. The selected family is therefore live on R at at most nineteen minus thirteen, namely six, slots.

On the other hand, for every binary factor family F,

2 live_F(span(x,y)) = w_F(x)+w_F(y)+w_F(x+y).

Every nonzero two-dimensional evaluation pattern contributes two to the right side. Slice ranks give w_F(x)≥6, w_F(y)≥4 and w_F(z)≥4, hence live_F(R)≥7. This contradicts the upper bound six. Thus C has exactly six active slots.

## One slack slot contradicts the diagonal identity

All three modes are now tight at x. Their three active groups are pairwise disjoint and occupy eighteen slots. At most one slot remains outside their union.

At any y∈R, each factor family can evaluate nontrivially only on its own six-slot group and on the possible remaining slot. On its own group, the evaluations at y and z=x+y are complementary because its evaluation at x is one. On the other two groups both evaluations vanish by tight radical annihilation. The possible remaining slot has evaluation zero at x, so its evaluations at y and z coincide. Thus

w_F(y)+w_F(z) = 6+2 ε_F,

where ε_F is zero if no remaining slot exists, and otherwise is that remaining factor's binary evaluation at y. The elementary rank floors make the left side at least eight. Consequently a remaining slot exists and ε_A=ε_B=ε_C=1.

Evaluate the decomposition at (y,y,y). On each of the eighteen grouped slots, the two opposite factors vanish at y, so its product is zero. The one remaining slot contributes 1·1·1=1. Hence τ(y,y,y)=1, contradicting alternation. This completes the proof.

## Finite data and scope

The 206 x,y,z witnesses and exact ranks are the existing frozen table from `../cross_mode_directions18/directions.json`; `input.json` pins its SHA256. That table has already received an independent packed3×3 matrix and exhaustive binary-span audit. `verify.py` independently replays that audit and checks the pair-weight conclusion on all eighteen genuine rank-nineteen all-mode controls, checking all512 tensor coefficients as well.

The current rank-eighteen search can use precisely the same618 positive pair threshold clauses proposed by the earlier result. This strengthening adds no clauses there; it shows those clauses also hold for rank-nineteen constructions. It does not give a tensor-rank lower bound twenty, since all three weights may exceed six.

The diagonal step and two-dimensional evaluation identity are binary. This proof does not automatically lift to the algebraic closure. Formalization is pending; no new packet is admitted by this result.
