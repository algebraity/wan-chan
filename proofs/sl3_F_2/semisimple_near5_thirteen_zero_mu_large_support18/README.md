# Large zero-mu supports: a forced weight-eight transfer and sharper profiles

Use exactly the hypotheses of [zero-mu small support](../semisimple_near5_thirteen_zero_mu_small_support18/README.md). An ordinary at-most-eighteen expression has a SEM input x with W=ker M_x. The A_x support is I5, B_I annihilates W, selected B is thirteen-live on J, and C_I(x)=0. Put H=support(C_x), h=|H|, and G=J minus H. The earlier reviewed result gives h>=8. In particular H is contained in J, all C_H(x)=1 and all C_G(x)=0; all A_J annihilate x.

The present theorem gives necessary large-support profiles, and for h=8 a precise change of near-five orientation at a second SEM point. It does not exclude the whole zero-mu or nonzero-mu branch. It uses the separately reviewed analytic SEM12 closure and its earlier FLAG chain, with full Lean composition pending. Every full factor lift, zero factor and repeat remains covered wherever the hypotheses permit it.

## Active ranks and the small complement

Write p=rank(A_H|W) and q=rank(B_H|W). The rank-four C_x slice contains both actual matrix images in its full opposite column spans. Their full ranks are4+p and4+q, and Sylvester gives p+q<=h−4. Since every A_J annihilates x, p<=3. The analytic SEM thirteen-live conclusion gives p>=1: otherwise at least h>=8 slots would be A-zero on W, exceeding the allowed five.

All35 actual two-planes in every SEM W have inherited ordinary restriction rank at least six. If q<=2, its common W-kernel contains a two-plane; I and H vanish there in mode B, leaving at most|G|=13−h<=5 terms. Contradiction. Thus q>=3. If h>=10 and q<=3, a nonzero common W-kernel point leaves at most three terms against the actual matrix floor four. Hence q=4 for h>=10.

There is a further two-mode bound. Let E be the common kernel of A_H in W. It contains x. On E_A×W_B×V_C, I vanishes in B and H vanishes in A, so only G remains. The actual tensor on W/span(x) is three-dimensional volume with full output image D3. If p=1, E has quotient dimension two and this restricted tensor has ordinary rank at least four. If p=2, it has quotient dimension one and matrix rank two. Thus p=1 requires h<=9, and p=2 requires h<=11. These use the earlier formal determinant and actual volume lemmas, not pointwise polynomial interpolation.

The consequences are initially (p,q)=(1,3) at h8; (1,3),(2,3),(1,4) at h9; (2,4) at h10; (2,4),(3,4) at h11; and (3,4) at h12 or13. The two q3 cases at h9 are excluded below.

## A rank-three B_H kernel is a noncentral rank-four input

For q=3, the full B_H span has rank seven. Its common full kernel is therefore a line. Its generator v lies in W because the W restriction already has a one-dimensional kernel. At v, only G contributes in the selected mode, so B(v)<=|G|<=5. The actual point floor forces rank M_v=4 and B(v)>=4.

The possibility v=x needs a separate argument. Then K=support(B_x) is contained in G. For h8 its size is four or five; for h9 it is four. The rank-four B_x defect gives p_K=rank(A_K|W)<=|K|−4, without assuming this rank positive. Restrict A to the common kernel of A_H and A_K inside W, and restrict B to W. Its quotient dimension is at least3−p−p_K. The I,H,K terms vanish, leaving13−h−|K| terms. At h8 these are respectively1/0 while the quotient restriction has rank at least4/2. At h9 none remain and the quotient restriction still has rank at least2. All five rank-zero-inclusive cases are checked in the data. Hence v differs from x.

There are exactly nine actual rank-four v in W other than x: three FLAG and six SEM. The data retains every one, with both ranks at v and x+v. Both paired matrix floors are at least four.

## A tight B_v point forces A_H(v) nonzero

Suppose q=3 and B(v)=4. Its support S4 lies in G. Tightness makes A_S and C_S annihilate W_v, hence both evaluate to zero at v. If A_H(v)=0, only I and G minus S can contribute to the A weights at v and z=x+v. Each outside A_i has A_i(x)=1, so its two evaluations are complementary. Every A_J annihilates x, so its two evaluations agree. Therefore

`A(v)+A(z) <= 5+2(|G|−4)`.

For h8 this is seven; for h9 it is five. Both contradict the actual paired point floors, whose sum is at least eight. Thus A_H(v) is nonzero. At h8, where p=1 with line alpha, this says alpha(v)=1.

## Weight eight forces a new mu-one SEM13 orientation

At h8 we have p=1,q=3 and |G|=5. Let alpha be the active A_H line and E=ker(alpha) inside W, so E/span(x) is a quotient plane. For every noncentral v in W, the actual bilinear form tau(E,W,v) is nonzero. Its matrix rank is two if alpha(v)=1 and one if alpha(v)=0.

If B(v)=4, the preceding paragraph forces alpha(v)=1. The tight support S4 in G gives C_S(v)=0. On E_A×W_B×{v}_C, I and H vanish, leaving only the single G minus S slot. Its matrix rank is at most one, whereas the actual rank is two. Thus B(v) cannot be four. It must be five, supported on every slot of G.

The rank-four near-five B_v slice forces either A_G or C_G to annihilate W_v. The C-zero orientation is impossible: it would make all C_G(v)=0, so the same E×W×{v} restriction would vanish, contrary to its positive rank. Thus A_G annihilates W_v.

Since A_G(v)=0, if alpha(v)=0 the A paired weights would sum to only five, again below eight. Hence alpha(v)=1. Furthermore C_G(v) is nonzero for an independent reason: if all five evaluations were zero, tau(E,W,v) would vanish because only G survives on that restriction. The proof does not infer nonzero evaluations merely from a full column rank.

Tight/near matrix images now give rank(A_G)=4 with span Ann(W_v). Its kernel is one-dimensional, generated by a nonzero binary vector P. Alternation puts C_G(v) in that kernel, and the preceding nonzero argument gives C_G(v)=P. The full C_G span has rank five because it contains Ann(W_v) and a column evaluating to one at v.

The analytic FLAG no-five theorem excludes a FLAG v, because B(v)=5. Thus v is SEM. Exactly five A columns, namely G, are zero on W_v, so A is at most thirteen-live there. The analytic SEM twelve-live exclusion gives exactly thirteen. Relabel the modes as source B, selected A, other C at this new point v. Its near-five outside set is G, and its other outside point evaluations are the nonzero kernel vector P. This is precisely a **mu-one SEM13 instance**. The transfer preserves every original full factor and does not produce a new decomposition or a negative result for the mu-one branch.

## Weight nine cannot have q=3

At h9 and q=3 the same kernel v is noncentral rank four, and G has four slots. Thus B(v)=4 on all of G, so C_G(v)=0 and A_G(v)=0 by tightness. On E=ker(A_H|W) in mode A and W in mode B, only G remains. Contracting at C=v therefore gives tau(E,W,v)=0.

If p=1, E/span(x) is a plane, and this volume contraction is always nonzero. Contradiction. If p=2, E/span(x) is a line. A volume contraction at v vanishes on that line only when it equals span(v mod x). Then A_H(v)=0, contradicting the paired-point bound above. Both q3 cases are excluded. Hence h9 forces exactly (p,q)=(1,4).

There are two useful remaining restrictions at h9. First E=ker(alpha) is a three-space on which only I5 and G4 contribute, so it has an ordinary expression of length at most nine. Four of the seven actual such kernels contain a certified rank-ten pencil and are impossible. Only the three kernels whose maximum inherited pencil floor is eight remain. Second G4 alone realizes tau(E_A,W_B,V_C), whose ordinary rank is exactly four: it is at least four by the formal volume argument, and this expression supplies the matching upper bound. In a minimal expression the pair products are independent, so its full C factors belong to its actual third flattening space. That space is D3 for every alpha. Consequently span(full C_G)=D3, of dimension three. This minimality concerns this four-term restricted volume tensor, not a thirteen-term or full eighteen-term optimality assumption.

At h11 with p=2, the active A_H kernel is a two-plane containing x, and only I5 plus G2 contributes there. It cannot have pencil floor eight, so it must be one of the three actual floor-six planes through x. No analogous further negative conclusion is claimed for the remaining profiles.

## Complete finite calibration and scope

The frozen records contain all28 actual SEM radicals, all980 pencil records, the196 active line kernels with maximal inherited pencil witnesses, and all252 noncentral rank-four kernel points. For each point they check all seven quotient-plane and all seven quotient-line contraction ranks, giving3,528 literal rank records. They also verify the full D3 output image at every active line kernel, both tight paired-weight bounds and all five central-kernel scalar cases. The remaining seven rank profiles are listed exactly.

The previous zero-mu small-support theorem and the new analytic SEM12 closure are explicit dependencies. The FLAG chain is used to identify the transferred point v as SEM. No full factor lift, zero projection or repeat is discarded; no global minimum-six, ordinary lower-eighteen, solver, extension-field classification, production admission or rank-nineteen conclusion is used. Independent review and formalization remain pending. The global certified interval is18–19.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_near5_thirteen_zero_mu_large_support18/verify.py`.

Data SHA256: `20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030`.
Verifier SHA256: `a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5`.
Both freezing and ordinary JSON round-trip replay pass.
