# Two modes cannot both attain a rank6 plane floor9 at length18

Let τ be a symmetric alternating trilinear tensor on F2^8, and suppose it has a decomposition with18 summands a_t⊗b_t⊗c_t. Let W be a binary plane whose three nonzero directions x,y,x+y all have contraction rank6. For any two of the three covector families, their live counts on W cannot both equal9. Consequently their live counts have sum at least19, and at least two of the three mode live counts on W are at least10.

Here live_m(W) counts summands whose mode-m covector restricts nontrivially to W. No factor distinctness, nonzero-factor assumption or tensor rank lower bound is needed.

For a family f, termwise binary linear evaluation gives

    2 live_f(W)=wt_f(x)+wt_f(y)+wt_f(x+y).

Every weight is at least the corresponding contraction matrix rank6. Therefore live_f(W)≥9; if live_f(W)=9, each of its three weights is exactly6.

Suppose modes a and b both have live count9. Fix a nonzero z in W. Both have weight6 at z, so their decompositions of the contraction attain its matrix rank. The tight-slice radical theorem gives that every active a-slot has b_t(z)=c_t(z)=0, and every active b-slot has a_t(z)=c_t(z)=0: the alternating contraction has z in its radical. Thus the6 active a-slots and6 active b-slots are disjoint, and c is zero on all12 slots. Its weight is at least6, so it is active on exactly the remaining6 slots. The three active sets partition all18 summands.

It follows that for every slot t and every nonzero z in W,

    a_t(z)+b_t(z)+c_t(z)=1.

But a_t+b_t+c_t is a linear covector. Its values at x and y add to0, so its value at x+y is0, contradicting the displayed value1. Hence two mode live counts cannot both be9. Since every count is at least9, each pair has sum at least19. If two of the three counts were below10 they would both be9, so at least two counts are at least10.

The sl3(F2) trace tensor is symmetric alternating and all the required contraction ranks are exact finite matrix ranks. `planes.json` identifies all plane orbits satisfying the three rank6 conditions, their representatives and explicit pencil witnesses. Orbits whose already certified pencil rank is at least10 satisfy the result immediately from the existing individual-mode bound. Only pencil-rank9 orbits give a new cross-mode restriction; orbit65 is already strengthened to10 in every mode, so it can be omitted from a new packet.

For each remaining representative W, a Boolean encoding can impose all three clauses

    atLeast10(live_a(W)) OR atLeast10(live_b(W)),
    atLeast10(live_a(W)) OR atLeast10(live_c(W)),
    atLeast10(live_b(W)) OR atLeast10(live_c(W)).

For a valid decomposition the canonical cardinality values extend to satisfy these clauses, since the mathematical result guarantees one true count in each pair. A sound one-direction positive threshold counter suffices when used this way. This is a universal length18 implication over F2, including nonminimal or padded decompositions. It depends only on contraction rank floors, binary plane identities and the checked tight-slice radical theorem. Agent3 must formalize and review it before Agent1 admits any packet.

## Useful mixed-plane corollary of the206-direction theorem

The stronger result in `../cross_mode_directions18/README.md` gives, at every rank6 direction, the sum of any two family weights at least13. At a rank4 direction the same sum is at least8 by the elementary slice floors. For a plane W with two rank6 directions and one rank4 direction, summing a pair of family plane identities yields

    2(live_m(W)+live_n(W)) ≥ 13+13+8=34.

Thus live_m(W)+live_n(W)≥17. Each individual live count is at least8, since its three weight floors sum to16. The two mode counts cannot both be8, so at least two of the three mode live counts are at least9.

The two pencil-rank8 orbits with this rank profile are orbit2 (21 planes, representative{2,9,11}) and orbit58 (28 planes, representative{25,38,63}). `mixed_planes.json` lists all49 planes explicitly with existing orbit/aut witnesses and direct contraction rank profiles. For each plane, the three positive OR-of-atLeast9 live-count clauses give147 clauses, apart from gates. Their validity is a direct corollary of the reviewed206-direction implication and the binary plane identity; no new pencil or3D rank premise is used. Agent3 must review this corollary and its encoding before admission.
