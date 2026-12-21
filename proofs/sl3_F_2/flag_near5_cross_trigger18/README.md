# Near-five roles switch across commuting FLAG triggers

Suppose a single family A has weight five at distinct commuting FLAG inputs x,y in a full ordinary binary decomposition of the actual tensor with at most eighteen terms. Label the other modes so the profile at x is `(5,k,5)`, with B the unique thirteen-live mode. Then the profile at y is `(5,5,l)`, with C the unique thirteen-live mode. Here k,l belong to 10,11,12. At `z=x+y`, which is again a FLAG input, the exact three weights are

`(10,k-5,l-5)`.

It follows that **k=10 if and only if l=10**. If both are ten, the three FLAG points have cyclic profiles `(5,10,5)`, `(5,5,10)`, `(10,5,5)`, and the eighteen terms split into three disjoint five-slot frame blocks and a three-slot remainder as described below. If both lie in 11,12, the z profile is `(10,6-or-7,6-or-7)`, with no weight five.

These are exact necessary coupling identities, not a refutation of either remaining branch. No global minimum-six premise or factor distinctness is used. Global rank stays 18–19; formal composition and admission remain pending.

## Disjoint five-slot supports and switched minimal role

Use the [high near-five profile](../flag_near5_high_profile18/README.md). The A x-active support I_x has five slots and is exactly the set where B vanishes on W_x. The A restrictions on I_x are a common W_x covector. At y they are uniform. If all were one, A's y-active support would equal I_x and A(x+y) would be zero, contradicting the actual nonzero contraction. Thus all are zero, and the A y-active support I_y, also of size five, is disjoint from I_x.

A's own radical-live count is at least fourteen at each trigger, so it is not a minimal-live mode. The minimal mode at y cannot be B either, by the [commuting minimal-pair obstruction](../flag_commuting_minimal_live_pair18/README.md). It must be C. Thus the point profiles and respective W-zero block sets are exactly as stated: I_x is B's W_x-zero set; I_y is C's W_y-zero set. No independent relabeling of the paired factors is imposed.

## Uniform cross evaluations determine the third profile

At the y trigger, all B restrictions on I_y equal one common W_y covector with value one at y. Because x belongs to W_y, their B(x) values are uniform. They cannot be zero: I_y lies outside I_x, hence in B's thirteen W_x-live slots, and only `13-k<=3` of those slots are B(x)-inactive. Five I_y slots cannot fit there. Therefore all B(x) values on I_y are one. The B(y)-active support I_y is contained in its B(x)-active support, and

`wt_B(x+y)=k-5`.

The symmetric argument gives C(y)=1 throughout I_x, whose five slots are exactly C's x-active support. Hence

`wt_C(x+y)=l-5`.

A's x and y supports are disjoint, so its z weight is ten. For distinct commuting FLAG inputs their sum is FLAG: this is verified directly on all forty-two actual pairs (equivalently they lie on a common ruling in the rank-four Segre parametrization).

If exactly one of k,l were ten, exactly one entry of the z profile would be five. The complete near-five profile requires zero or exactly two five entries. Thus the mixed case is impossible, proving `k=10 iff l=10`.

## Exact three-frame form when both middles are ten

When k=l=10, B and C are both five-active at z. Let I_z be this common five-slot support. The near-five theorem makes it the zero-on-W_z block for A. The preceding identities identify it simultaneously as

`I_z = (B x-active support) minus I_y`

and

`I_z = (C y-active support) minus I_x`.

Thus I_x,I_y,I_z are pairwise disjoint, each of size five. Exactly three slots R remain. With plane coordinates `(x,y)`, their factor evaluations are fixed as follows:

| Slots | A(x),A(y) | B(x),B(y) | C(x),C(y) |
|---|---|---|---|
| I_x, five | 1,0 | 0,0 | 1,1 |
| I_y, five | 0,1 | 1,1 | 0,0 |
| I_z, five | 0,0 | 1,0 | 0,1 |
| R, three | 0,0 | 0,0 | 0,0 |

The full B columns on I_x form the rank-four all-ones-kernel frame in Ann(W_x); the C columns on I_y give the corresponding frame in Ann(W_y); the A columns on I_z do so in Ann(W_z). The remaining full factors and all extensions outside the plane remain free subject to the actual tensor equations. This is a necessary normal form, not an eighteen-term witness or a complete finite frame search.

Each family has exactly ten factors live on the commuting two-plane. Its existing rank-eight pencil floor is respected, so the block table alone supplies no contradiction.

## Frozen checks

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_near5_cross_trigger18/verify.py`. It checks dependency pins, all forty-two actual sums, all nine middle-weight scalar alternatives and the complete block evaluation identities. The universal support/frame argument above supplies semantic coverage. No solver or production packet is included. All finite scalar choices are binary; no algebraic-closure statement is asserted.
