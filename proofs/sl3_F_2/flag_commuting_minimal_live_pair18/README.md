# Two commuting FLAG radicals cannot both be thirteen-live in one factor family

In a full ordinary binary decomposition of the actual `sl3` trace tensor with at most eighteen terms, no one factor family can have radical-live count thirteen at two distinct commuting FLAG inputs x,y. Consequently

`[L_B(W_x)>=14] OR [L_B(W_y)>=14]`

for each family B and each of the forty-two unordered commuting FLAG pairs. There are 126 prospective positive guards. This is a necessary local coupling, not a universal fourteen-live floor; the single thirteen-live escape and the sharp bare centralizer rank thirteen are preserved. Global rank remains 18–19. Formal composition and production admission are pending.

## Proof by the two five-slot frames

Suppose one family B were thirteen-live at both radicals `W_x=ker M_x` and `W_y=ker M_y`. The complete [near-five profile](../flag_near5_live_profile18/README.md) forces length eighteen. Both opposite modes A,C have point weight five at each of x and y. Let I_x and I_y be B's respective five W-zero slot sets. They are exactly A's x-active and y-active supports, respectively. On I_x, the A restrictions to W_x are one common covector with value one at x.

Because x,y commute, y belongs to W_x and x belongs to W_y. A's values at y on the whole I_x are therefore uniform. If this common value were one, all five I_x slots would be active at y. Since A's full y weight is five, its active support would equal I_x=I_y. The two evaluations A(x) and A(y) would be identical on all eighteen slots, so A(x+y) would be identically zero. But x+y is nonzero and its actual contraction has nonzero matrix rank. This is impossible.

Hence the common value is zero and I_x is disjoint from I_y. All B factors on I_x vanish at x by construction. All B factors on I_y vanish on W_y, and therefore at x since x belongs to W_y. Thus ten distinct slots have B(x)=0, leaving B point weight at x at most eight.

The independently reviewed [high-profile composition](../flag_near5_high_profile18/README.md), applied to B's minimal W_x-live count, instead requires B's own FLAG weight at least ten. This contradiction proves the claim. No radical-intersection dimension, factor distinctness, original nonzero premise or full-factor normalization is used.

The generic support argument actually shows own B(x)<=8 whenever both minima occur, prior to using the high-profile lower bound ten. The contradiction is therefore explicit and does not depend on the thirteen-weight upper-count cut.

## A small global incidence consequence

In the exact binary rank-four Segre geometry, the twenty-one FLAG points are the pairs `(u,v)` with nonzero three-vectors and `v dot u=0`. Fixing one of the seven nonzero u partitions them into seven triples, each a clique of distinct commuting FLAG inputs. The pair obstruction permits at most one thirteen-live radical per family in each triple. Hence each family's thirteen-live FLAG set has size at most seven.

This incidence bound is optional: the pair guards already express the stronger local condition. It does not say that all remaining radicals have any one fixed point weight, and its union over three modes does not exclude all eighteen-term decompositions.

## Exact support replay and optional cross-trigger interpretation

`data.json` preserves all twenty-one FLAG records and lists the complete forty-two commuting pairs. `verify.py` independently reconstructs actual three-by-three commutators, radicals, nonzero x+y contractions, and the elementary Segre seven-triple partition. It checks the eighteen-slot arithmetic eight-versus-ten contradiction. No solver is used.

Equivalently, if one family A has weight five at distinct commuting x,y, the two opposite minimal-live roles must switch. They cannot be the same B, because that is precisely the excluded two-minimum situation. This interpretation is only a consequence of the complete near-five profile; no additional cross-trigger tensor equation is assumed here.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_commuting_minimal_live_pair18/verify.py`. Every finite incidence statement is binary. This directory supplies no emitter, production admission or algebraic-closure conclusion.
