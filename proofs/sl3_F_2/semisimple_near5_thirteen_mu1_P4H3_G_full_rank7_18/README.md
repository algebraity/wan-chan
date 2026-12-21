# The P4/H3 selected G factors have full span at least seven

In the precise mu-one point-seven P4/H3 form, the ten full selected B_G covectors span at least seven dimensions. Thus the earlier 307 exact selected spans reduce to the thirty rank-seven hyperplanes and the full rank-eight space. Neither remaining rank is excluded here. This is a necessary completion constraint, not a point-seven or global rank exclusion.

The proof retains the same original I5/H3/G10 terms and all full factor coordinates. It uses no optimality or global minimum-six premise after the precise reviewed form. The ordinary pencil lower bounds and earlier full-J span theorem are explicit predecessors. The new finite cover checks all twenty-eight actual SEM centers directly.

## Retained full-coordinate facts

Use the [P4/H3 full form](../semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/README.md). Write W=rad(M_x), N=Ann(W). The full source A=x slice is supported on I5, so span(C_I) contains N. The C=x slice is supported on P4 inside I and H3, so span(A_P union A_H) also contains N. These are full covector containments.

The full H first factors are the nonzero three-column circuit

`A_H=[u0,a,u0+a]`,

where u0 is a fixed nonzero element of N. Any two H first columns span the entire H plane, and hence contain u0. The outside C_i0 factor is exactly the SAME full covector u0. The selected outside factors satisfy the four-column relation sum(B_P)=0. The [reviewed full-J theorem](../semisimple_near5_thirteen_fullspan18/README.md) gives span(B_J)=V*, without assuming that J is a minimal local algorithm.

The [corrected independent-alpha/beta domain theorem](../semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/README.md) supplies two unconditional full-coordinate facts: D, the three-dimensional output image tau(ker(alpha),W,-), is contained in span(B_G), and B_G restricted to W has rank four. Only those facts from that theorem are used below; its optional SEM-live point cuts and beta-dependent center bounds are not used.

## A putative small span supplies a common plane

Suppose rank(full B_G)<=6. Its common input kernel has dimension at least two. Choose a two-plane U inside it. Since D is contained in the selected span, U is contained in D perp. Since B_G restricted to W has full rank four, U intersects W trivially.

At canonical x=64, D perp is five-dimensional and meets W in span(x). It has exactly 155 two-planes; fifteen contain x. Hence there are exactly 140 possible U disjoint from W. The same complete literal set is rebuilt for each actual SEM center.

On U in selected B mode, all G terms vanish. The original I5 and H3 therefore give an ordinary expression of length at most eight for the actual pencil tau(V,U,V). The inherited actual pencil lower table partitions the 140 possibilities into:

- 96 pencils with lower bound ten;
- 8 rank-eight pencils having three rank-four points and a two-dimensional common radical disjoint from W;
- 36 rank-eight pencils having one regular point and two rank-four points.

No putative term is removed before the appropriate actual minimality argument. The rank-ten pencils are immediately impossible with eight remaining terms.

## Minimal eight excludes the eight all-rank-four pencils

For any remaining U the ordinary pencil lower bound is eight, so the original I/H expression has minimum length exactly eight. Every pair-product list in that local expression is linearly independent: a relation among two-mode products absorbs one coefficient in the third mode and yields a local expression of length at most seven. This absorption concerns the local pencil only; it is not asserted to preserve the entire tensor.

Let p be a common radical input of both pencil matrices. The contraction at A=p is zero. Independence of the B_U tensor C pair products forces A_i(p)=0 on all eight I/H terms. But their full A span contains N, from the C=x slice. Thus every n in N annihilates p, forcing p in W.

For each of the eight all-rank-four pencils the certificate supplies a nonzero common radical point p outside W, and an explicit coefficient tau(x,e_i,p)=1. This is the direct contradiction to N(p)=0. Each p is checked against all actual pencil matrix rows. No inferred zero from a negative rank oracle is used.

## A regular common-kernel point makes all eight selected factors act

It remains to handle a pencil with regular v and rank-four u,w satisfying v=u+w. The [regular-kernel theorem](../semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/README.md) gives B_i(v)=1 for ALL five outside I slots. Its proof uses the actual rank-six slice and the rank-one restriction contradiction, preserving every full factor.

Let m be the number of H factors acting at v. The four possibilities are complete.

If m=0, B(v)=5 is below the actual matrix rank six. If m=1, the six-term slice is tight, so all its full C columns annihilate rad(M_v), and therefore v itself. Those columns contain all C_I, whose span contains N. This would make every n in N annihilate v, contradicting v outside W.

If m=2, the seven-term rank-six slice has opposite radical-rank sum at most one. Its active C span contains N through C_I. Its active A span also contains N: it contains A_P and any two full H columns, which span all A_H. Since v lies in its own contraction radical and v is outside W, each opposite active radical rank is positive. Their sum is at least two, a contradiction. This applies the full near-slice defect inequality; it does not assume global point minima or active-factor independence.

Therefore m=3. Every original I/H selected factor evaluates one at v, and B(v)=8. This conclusion is separate from the old regular-kernel frame/alpha image restriction and strengthens it without modifying that frozen package.

## The two tight rank-four slices force u0 to be zero

Every nonzero local first factor evaluates one at v=u+w, so it evaluates one at exactly one of u,w. Thus the eight original terms split between the two point slices. Each actual point has rank four; the split must be exactly four plus four, and both matrix expressions are tight.

The selected J factors span all full V*. Their restrictions to U therefore have rank two. The G restrictions vanish on U, so B_H restricted to U has rank two. All three H factors act at v; only two nonzero covectors of U take value one there. Hence the H factors split two plus one between u and w. Name u as the point with two H terms. It has two I terms, and w has the other three I terms.

The P4 relation gives an even number of P terms at u. Since precisely two I terms act there, B_i0(u)=0. Therefore B_i0(w)=1. Tightness at w puts the full active C_i0=u0 in Ann(W_w).

At u, tightness puts the two active H first columns in Ann(W_u). Any two H first columns span all A_H, including u0. Thus u0 also belongs to Ann(W_u). We already know u0 is in N=Ann(W).

For every one of these 36 actual pencils, W+W_u+W_w is the FULL eight-dimensional input space. The certificates give eight independent literal vectors from the union of these three radicals. Hence their common annihilator is zero. The nonzero u0 cannot annihilate all three radicals. This contradiction excludes the last 36 kernel planes.

The argument requires the full-J span-eight predecessor, not full rank-eight for G. In particular it applies unchanged when the putative G span has rank four, five or six.

## Consequence, exact cover and limits

No two-plane can lie in the common kernel of all full B_G. Its common kernel has dimension at most one, so rank(full B_G)>=7. The earlier exact span cover leaves exactly thirty rank-seven spans and one rank-eight span per SEM center. The corresponding factor constraints, all N lifts, the original G coordinates and all still-unimposed tensor equations remain present.

The primary replay reconstructs all 28 times 140 actual kernel planes: 2,688 pencil-ten contradictions, 224 outside-common-radical coefficient witnesses and 1,008 positive eight-vector radical-sum witnesses. It checks all selected H support counts, all six two-I parity markers and all six coordinate forms of the three-column circuit. No solver is invoked. The local rank-eight minimal-product lemma is proved above and is not inferred from enumeration alone.

Run `PYTHONDONTWRITEBYTECODE=1 python -B proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_G_full_rank7_18/verify.py`.

Primary freezing and ordinary JSON replay pass. Agent2 independently reviewed the full proof and replayed every actual plane and witness in 0.378 seconds; see [the independent review](ANALYTIC_INDEPENDENT_REVIEW.md). Formal Lean composition is pending. There is no production change, point-seven closure, extension-field claim or global full-rank claim. The certified ordinary F2 interval remains18--19.

Frozen data SHA256: `606921842a76d6b087149499bda0ca015623a9efae65aed2830bc2f8252444b5`.
Primary verifier SHA256: `2523eea36d8fb8bc22e145f563e2263db2b839fb1916ecef66d8ebf67b8939e9`.
Independent audit SHA256: `27e02f416fab163ff8b3f67592b14dd69d0adec4137a697bc15fad0d8bfaac31`.
Independent receipt SHA256: `518260e0c703d2bc920fd1746d67e53a5b0f4b57b6cf736726d39adbb3e1de62`.
