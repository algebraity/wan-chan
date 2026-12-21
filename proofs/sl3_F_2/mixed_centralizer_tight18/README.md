# A rank-four tight mode excludes commuting rank-six tight modes

For every ordinary decomposition of the actual sl3(F2) trace tensor with at most eighteen terms, consider a plane R={0,x,y,z}, z=x+y, whose point contraction ranks are4,6,6 respectively and whose rank-six points y,z have common radical exactly R. If family A has weight4 at x, neither of the other factor families can have weight6 at y or z.

There are exactly49 such centralizer planes. The result yields588 new positive threshold-pair clauses. It permits zero and repeated factors, and uses only elementary matrix ranks, the tight radical lemma, the binary plane identity, and the already proved analytic rank-six cross-mode impossibility. It does not require a pencil tensor-rank certificate, flag-centralizer tensor-rank certificate, global lower18 or minimality.

## Proof

By symmetry assume w_A(x)=4 and w_B(y)=6. Put G_A={t:A_t(x)=1}, G_B={t:B_t(y)=1}. The radical R_x=ker M_x contains R: x lies in R_y=R and symmetry of the trace tensor makes y commute with x; the whole plane is therefore in R_x. This containment is checked directly for every listed plane as well.

Tightness at x makes B,C vanish on R_x at every G_A slot, hence also on R. Tightness at y makes A,C vanish on R at every G_B slot. Since x∈R, the groups are disjoint: A vanishes at x on G_B. The C family vanishes on R at their4+6=10 slots, so it is live on R in at most eight slots.

For family C the binary identity gives

2 live_C(R)=w_C(x)+w_C(y)+w_C(z).

The point matrix ranks give floors4,6,6, whose sum is16. Thus live_C(R)≥8. Equality is forced, and each point weight equals its floor; in particular w_C(y)=6. But w_B(y)=w_C(y)=6 is impossible for a rank-six direction in a length-eighteen decomposition, by `../cross_mode_directions18/README.md` (also strengthened to nineteen in the newer packet). This contradiction proves the assertion. Permute the modes or exchange y,z to obtain all clauses.

## Exact finite data and encoding

For each of49 planes, `data.json` gives the rank-four x, its two rank-six points, the full x radical, and the two rank-six radicals. The independent packed-matrix verifier checks the actual ranks, R⊆R_x, ker M_y=ker M_z=R, and the completeness of the49-plane list. It enumerates the twelve forbidden mixed direction/mode pairs per plane,588 in total.

The clause for ((A,x),(B,y)) is `(weight_A(x) at least5) OR (weight_B(y) at least7)`. All occurrences are positive threshold outputs; the existing counter semantics supplies the sound composition after formal verification. These clauses can share the rank4 threshold-five and rank6 threshold-seven circuits with the other cross-mode packets.

The verifier also checks the clauses on the eighteen genuine rank-nineteen all-mode controls. All currently known controls happen to satisfy them, but the theorem is explicitly restricted to at most eighteen terms. These larger controls test the data and proposed circuits; the mathematical proof supplies the length-eighteen necessity. Formalization and admission are pending. No global rank19 claim is made.
