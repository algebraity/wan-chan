# A rank-four kernel point in the remaining SEM12 point-six branch

Consider an ordinary decomposition of the actual sl3(F2) trace tensor with at most eighteen terms. Let selected family B have twelve live factors on the radical W of a semisimple input x and weight six at x. Write J for the twelve radical-live slots, I for the outside slots, K for the selected six x-active slots and R=J minus K.

The [outside active-span theorem](../semisimple_minimal12_outside_active_span18/README.md) gives, for each opposite family A or C, a six-dimensional full outside span with physical common kernel H of dimension two in W avoiding x. The active K restrictions are multiples of a nonzero line alpha, and alpha is nonzero on H. Consequently H intersect ker(alpha) has a unique nonzero point y.

**That actual input y has contraction matrix rank four.** This is a necessary condition, not an exclusion of the point-six branch. It reduces each opposite family's complete physical H/line choices from 168 to 108 per semisimple input, with both choices retained independently subject to the original tensor equations. No relation H_A=H_C or alpha=gamma is imposed.

## Proof retaining every full factor

Choose either opposite family and call it A. By construction all outside I columns and all active K columns of A vanish at y. Therefore only the six R slots can contribute to the A=y contraction. Suppose that contraction had matrix rank six. All six R slots must then be active, and their rank-six expression is tight. The tight-radical lemma puts every corresponding full B_R column in Ann(rad(M_y)), so in particular B_R(y)=0, since alternation gives y in rad(M_y).

Also B_I(y)=0, because B_I annihilates W and y lies in W. Thus the B=y point support is contained in K, of size six. Its actual matrix rank is six, so its weight is exactly six. We have forced two different modes A and B to be tight six at the same actual rank-six input. The established [cross-mode regular tight exclusion](../cross_mode_directions18/README.md) forbids this at length eighteen (and its separately proved length-nineteen strengthening also suffices). The length-eighteen theorem permits zero or repeated original factors and has no centralizer-rank, minimality or global tensor-lower-bound premise. Padding gives its at-most-eighteen use.

Every nonzero actual input has matrix rank four or six, so y must have rank four. The identical argument applies to the other opposite family C. No full extension or original factor has been fixed or discarded.

## Complete finite consequence

The pinned outside-span packet contains all twenty-eight semisimple radicals, all twenty-eight possible H avoiding x per radical, and all six eligible nonzero active lines on each H. This packet checks all 4,704 ordered H/line records. The 1,680 records whose common kernel point has rank six are rejected using an explicit existing cross-mode witness. The other 3,024 records remain, exactly 108 per actual semisimple input.

For each x, the H point-rank profiles and retained line counts are:

- one floor-ten plane with profile (6,6,6), zero retained lines;
- six floor-ten planes with profile (4,6,6), two retained lines each;
- fifteen floor-eight planes with profile (4,4,6), four retained lines each;
- six floor-eight planes with profile (4,4,4), six retained lines each.

The sum is 108. Both opposite ordered choices remain covered; this statement supplies no tensor realization or joint-pair sufficiency.

The verifier binds the exact previous data and source hashes, independently checks actual point matrices and every rejected point's cross-mode radical witness, and checks the complete retained/rejected SET and profile counts. The mathematical proof above uses only the previously proved outside-span/active-line consequences, tight factorization, actual matrix ranks and the cross-mode exclusion. It uses no FLAG-five result, global minimum-six premise, global lower bound eighteen or original nonzero/distinctness hypothesis. Independent review and formalization are pending. No solver or production change is involved.

Independent review passes (0.490s; complete 4,704-key actual partition and 206 cross-mode witnesses). Frozen primary data/source and original receipts are unchanged. Lean composition remains pending.
