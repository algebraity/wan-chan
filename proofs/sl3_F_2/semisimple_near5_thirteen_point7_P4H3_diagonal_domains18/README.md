# P4/H3 point-seven diagonal and complete full-factor domain cover

This package gives necessary conditions for the precise P4/H3 normal form below. It does **not** exclude this point-seven branch. In particular, selected-factor spans of rank at most seven remain covered and open. All statements concern ordinary decompositions over F2 with at most eighteen terms. There is no new global rank claim or Lean theorem here.

The immutable source/data dependencies are listed in `data.json`. The completed analytic SEM12 exclusion is used for the separate point-support cuts below, through the universal SEM radical-live lower bound thirteen. The diagonal identity and rank-stratified cover do not use that lower bound after the stated normal-form hypotheses. Nothing here assumes a global minimum point weight six or removes a zero projected factor.

## Exact hypotheses and notation

Use the frozen `semisimple_near5_thirteen_mu1_point7_P4H3_full_form18` normal form, with its original full covectors. The SEM input is x, its four-dimensional contraction radical is W, and N=Ann(W). The original eighteen slots are I5 and J13. The source family A has A(x)=5 supported on I; the selected family B has W-live thirteen, precisely J. Thus B_I annihilates W. In the mu-one C(x)=7 case, C(x) is one on P4 inside I and H3 inside J; write G=J\H, of size ten.

This package treats the normal form with the active opposite radical ranks (2,1):

- A_H=[u0,a,u0+a], with nonzero u0 in N and alpha=a|W a nonzero covector annihilating x;
- B_H=[b+du,b+dv,b], where b|W=beta is nonzero and beta(x)=0;
- G has A_j(x)=C_j(x)=0, with all remaining coordinates arbitrary.

The order on I is i0,P1,P2,P3,P4. Write B_P4=B_P1+B_P2+B_P3, c=C_P4|W, and dv=sum_j zeta_j B_Pj. The frozen form gives C_Pj|W=c and A_Pj|W=c+d+zeta_j alpha, while A_P4|W=c+d. The terms with i0 and H0 have a zero outer W restriction. Write h1=C_H1|W and h2=C_H2|W. These are the original unrestricted full-factor restrictions; in particular c(x)=h1(x)=h2(x)=1. Neither b nor dv is replaced by a projection in the identities below.

## Full-output identity and formal alpha-divisibility

The entire I/H contribution to W_A x V_B x W_C is exactly

    F_I + F_H = alpha (x) dv (x) (c+h1)
                + alpha (x) b  (x) (h1+h2).

Here `(x)` denotes the tensor product. The I part is alpha (x) dv (x) c; the common c+d terms cancel using the four-column B circuit. The H part follows by substituting the displayed full B_H columns. This is an identity in the **full eight-dimensional middle output**.

The verifier checks all coefficients of this identity with 55 independent scalar variables, representing arbitrary four-dimensional alpha,c,d,h1,h2 and full eight-dimensional b,B_P1,B_P2,B_P3, together with the three zeta coefficients. Scalar monomials are sorted tuples **with repeated variables retained**. Squares in the individual terms cancel only through the circuit identity; there is no Boolean reduction.

Set the two outer inputs equal to a formal w. The actual tensor has zero diagonal coefficientwise, so

    sum_G A_j(w) C_j(w) B_j
      = alpha(w) [(c+h1)(w) dv + (h1+h2)(w) b].

In particular, on the quotient two-plane H_alpha=ker(alpha) in W/<x>, the three ordinary quadratic coefficient rows (s^2,st,t^2) lie in the kernel of the full selected-column map F2^10 -> V*. This inference uses ordinary formal polynomials, rather than checking only the four binary inputs.

## Full selected span: exact 307-space classification

Let S=span(full B_G). Two unconditional facts hold.

First, D=the full output image of tau(ker(alpha),V,W) is contained in S. The I/H tensor vanishes when its first input is in ker(alpha). The actual output is the three-dimensional volume image D, independently of alpha. The verifier rebuilds this for all 28 actual SEM inputs and all seven alpha directions. At canonical x=64, D=span[1,4,128] and N=span[2,8,16,32]. The restrictions D|W are precisely the covectors annihilating x, and D intersects N trivially.

Second, B_G|W has rank four. Otherwise a nonzero input v in W kills every B_G. The I slots also vanish at v, and only the three H slots remain, contradicting the actual minimum nonzero contraction rank four. Consequently S has dimension r between four and eight.

Choose the fixed physical covector ell with ell(x)=1 and ell=0 on the stored quotient basis of W. Every possible S has the **exact** expression

    S = D + E + <ell+n0>,       E=S intersect N,

where the sum is direct, E is an arbitrary subspace of N, and n0 runs over all cosets N/E. Conversely each displayed space has the required image in W*. This yields the complete counts

| full selected rank r | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|
| exact spaces | 16 | 120 | 140 | 30 | 1 |

The verifier generates all subspaces by adjoining vectors. As an independent quotient count, it generates all 374 subspaces of a five-space and retains exactly the 307 whose point-evaluation projection is nonzero. All 307 physical full spaces per actual SEM input and all 2,200,576 covector-membership tests are explicit. No mode GL normalization or discarded N lift occurs.

## Compact complete disjunction: 30 or 7 domains

If r<=7, choose any nonzero common kernel input v of S. It belongs to D-perp and is outside W. There are exactly thirty such physical inputs, giving the full factor domains B_j in Ann(v), separately for every G slot. Every rank-r space above has exactly 2^(8-r)-1 of these kernel points. Their actual types are twelve rank-four and eighteen rank-six points. **No one of these thirty domains is excluded here.** A stored linear-algebra/product control has selected rank seven and three independent diagonal coefficient rows; it demonstrates why the following rank-eight inference cannot be applied to this stratum. That control is not an actual tensor algorithm.

If r=8, the full selected-column kernel has dimension two. The three quadratic coefficient rows on H_alpha are dependent. Therefore a nonzero symmetric 2-by-2 binary matrix Q satisfies, for every G slot,

    (A_j|H_alpha)^T Q (C_j|H_alpha) = 0.

There are seven such nonzero Q. Three have rank one and allow twelve of the sixteen ordered projected factor pairs; four have rank two and allow ten pairs. Every projected covector has all thirty-two of its full Ann(x) preimages retained independently in each opposite mode. The allowed ordinary product matrices span a hyperplane of the full 7-by-7 matrix space; the verifier checks dimension forty-eight directly. This is a constraint on factors, not a replacement of rank-one products by arbitrary matrices in that hyperplane.

Thus every original completion is included in the rank split consisting of thirty full selected hyperplanes or seven opposite bilinear domains. The cases within either list may overlap. The rank split and the exact 307-space classification are complete; rank eight is never imposed as a premise on the original completion.

## Additional point cuts and precise dependency scope

In this P4/H3 form, A_H0=C_i0=u0 is a fixed nonzero full covector whose W restriction is zero. The selected x-active set K lies entirely in G.

If B(x)=5, the near-rank-four contraction forces one opposite active W-rank to be zero. That gives five W-zero slots in K plus the appropriate already-zero slot H0 or i0: at least six zeros among eighteen. The completed analytic SEM12 exclusion gives each opposite family W-live at least thirteen, a contradiction. Equivalently both active opposite ranks must be positive while their defect sum is at most one. This excludes B(x)=5 in this precise normal form without a new orientation or a factor-nonzero assumption.

If B(x)=4, tightness forces both opposite K restrictions to vanish on W. The same support bound makes both opposite W-live counts exactly thirteen. Their zero sets are respectively K union {H0} and K union {i0}, with the full cross equality A_H0=C_i0=u0 retained. No term rewrite or SEM12 compression is inferred from this equality.

The existing center-profile theorem applies because I and H vanish in the selected family on E=ker(beta), while G10 alone represents the actual central hyperplane restriction. It gives selected point upper bounds eight, four, six for its three actual classes. Combining only the direct point-five exclusion gives the necessary point sets {4,6,7,8}, {4}, and {4,6}, respectively. These cuts use the analytic SEM12 support premise, whereas the preceding full-coordinate domain classification does not.

## Replay and limits

Run `PYTHONDONTWRITEBYTECODE=1 python verify.py` in this directory. `--freeze` writes the deterministic data during preparation; ordinary replay compares the full computed object with the frozen JSON. The verification receipt records runtime separately. Revision two independently passed (5.172 seconds): owned audit `6353d7eba34f1d5088f03b1fad995a69019f090036a044c1558da2e12c8e9b73`, receipt `8316d960ce128c8a467acd2340630d55ecce60cbdcc2892d1dcca47b79165271`. `ALPHA_BETA_CORRECTION.json` records the substantive pre-review alpha/beta indexing correction and binds the byte-preserved original snapshot. The corrected alpha domain contexts and beta center-count contexts are separate, complete, and independent.

There is no solver premise, no claimed full eighteen-term witness, no exclusion of rank-at-most-seven G spans, and no point-seven closure in this package. Earlier genuine local rank-ten controls remain valid. Formal Lean composition is pending; the certified global interval remains 18--19.
