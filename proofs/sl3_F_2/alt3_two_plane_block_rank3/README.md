# An alternating volume needs three terms outside a two-plane block

Let V have dimension three over a field, let omega be a nonzero alternating trilinear form on V, and let P,Q be two-dimensional subspaces of V*. Then omega cannot be written as

`K + a1 tensor b1 tensor c1 + a2 tensor b2 tensor c2`,

where K belongs to P tensor V* tensor Q. Thus at least three ordinary terms are needed outside this block. The generic proof below works over any field. The finite calibration is specifically binary and makes no extension-field classification or global tensor-rank claim.

## Short subspace proof

Put H=span(b1,b2), of dimension at most two. For every nonzero v in Ann(H), the two displayed ordinary terms vanish in the middle mode. The contraction omega(-,v,-) has rank two, radical span(v), and both opposite image spaces Ann(v). Since the remaining block has its two opposite images in P and Q, we get

`P=Q=Ann(v)`.

If H had dimension at most one, its annihilator would contain two independent nonzero inputs v,w. Their two annihilator planes differ, contradicting these equalities. Therefore H has dimension two. Let u span Ann(H). The equalities now say P=Q=H.

Contract in the first mode at u. The block vanishes because P annihilates u. The remaining two ordinary products must represent a rank-two matrix. Tightness puts both full third factors c1,c2 in its image Ann(u)=H; zero coefficients would already make rank two impossible. Contracting in the third mode at u likewise puts both full first factors a1,a2 in H. Every term now vanishes in the first mode at u, including the block, contrary to the nonzero rank-two volume contraction. This proves the claim.

The argument allows zero factors and repeated terms from the outset. It uses no decomposition minimality, point-weight count, or physical tensor automorphism. Its only dimension comparisons concern the stated three-dimensional alternating volume.

## Complete binary calibration and a sharp positive control

There are seven binary planes and49 ordered P,Q choices. The verifier explicitly constructs the whole twelve-dimensional P tensor V* tensor Q block, reduces the actual27 volume coefficients modulo it, and lists every quotient image of the343 nonzero ordinary products plus zero. For each image r, the complementary target+r is absent from that complete set. This directly excludes zero, one or two ordinary terms in all49 cases, with7,595 membership checks. It independently checks the complete possible middle-span sets used by the hand proof.

For P=Q=span(e1*,e2*), three outside terms suffice. Their factors are

`(e1*+e3*) tensor e2* tensor (e1*+e3*)`,

`(e2*+e3*) tensor e1* tensor (e2*+e3*)`,

`e3* tensor (e1*+e2*) tensor e3*`.

Over F2, subtracting their sum from the volume leaves a tensor entirely in the stated block. The literal27 coefficients are checked. This calibrates that the generic lower bound three can be sharp; it is not an algorithm for any larger actual tensor.

## A potential local use

In a SEM near-five application where all outside-five and inside-three circuit terms vanish on W cubed, suppose the selected point-active terms have both opposite quotient spans of dimension two, while only two other terms remain. Their quotient tensor is a nonzero three-dimensional alternating volume. The active group lies in a P tensor V* tensor Q block and the other group has at most two ordinary terms, contradicting this lemma. Such an application must separately establish its support, quotient and rank hypotheses with all original full factors retained. This package alone makes no ordinary-eighteen branch claim.

## Replay and status

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/alt3_two_plane_block_rank3/verify.py`. Freeze and ordinary JSON round-trip replay pass. Data SHA256 `8ef94433ba27b32ab8ef4ab2a7027c3f737161ef402f051e545b389068d1a48b`; source SHA256 `e6fdc02e3a58caa30e580e73eae15c6f09858dca873f3430e179d83ef9a7200e`.

Independent analytic review passes; formalization remains pending. There is no solver, production change or new global rank bound. The certified interval for the actual ordinary binary tensor remains18–19.
