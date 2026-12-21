# A minimum FLAG-live family has middle weight ten and regular weights eight

For an ordinary decomposition of the actual binary `sl3` tensor with at most eighteen terms, fix a FLAG input x and let W be its contraction radical. If one factor family B is exactly thirteen-live on W, its point weight at x is **at most ten**. This new upper bound uses only the five-slot common-frame structure of a minimum thirteen-live restriction, elementary matrix ranks and support counting. It does **not** use the earlier lower-ten or upper-twelve theorem, the R9 classification, four-pencil counting, a code enumeration or a solver result.

Composing this upper bound with the separately reviewed analytic lower-ten result gives the sharper profile

`B(x)=10, B(y)=B(x+y)=8`,

where y,x+y are the unique rank-six/rank-six pair in W. Every one of the thirteen B-live slots is live on their plane, and all three B(x)-inactive slots evaluate one at both regular inputs. Formalization and independent review are pending. The bare FLAG restriction rank remains thirteen, and the certified global rank interval remains 18–19.

## Five-slot structure and exact dependency scope

Write `T=sum a_t tensor b_t tensor c_t`, with the selected family B. The [minimum-live/near-five profile](../flag_near5_live_profile18/README.md) supplies the following structure whenever B has W-live count thirteen in an at-most-eighteen expression:

- There are thirteen selected live slots J and five other slots I; the expression has length eighteen.
- Both A and C have weight five at x, with common active set I. All A and C factors on J annihilate x.
- The B factors on I annihilate W. They form a rank-four five-column frame with sole relation `sum_(I) b_t=0`.
- The A restrictions on I are one common W covector u with u(x)=1. The C restrictions on I are one common W covector v with v(x)=1.

These are the only decomposition structure needed for the **new upper bound**. In particular there is no assumption on B(x) beyond the contrary hypothesis `k=B(x)>=11`. The common-frame derivation does not depend on the middle-four R9 exclusion. The full first-block extensions are unrestricted.

The frozen dependency file also pins the prior [high profile](../flag_near5_high_profile18/README.md) and [strict commuting theorem](../flag_near5_commuting_strict_live16_18/README.md). Their lower-ten and strict-point statements give convenient independently reviewed compositions. However, to avoid any such dependency in the new upper-ten theorem, the exact strict regular-point argument needed here is proved directly below. The lower-ten theorem is used only in the final **exact-ten corollary**.

## Actual regular pair geometry

In the canonical coordinates, `x=1`, `W=[1,2,32,64]`, and the unique regular pair is

`y=34, z=35=x+y`.

Both actual contractions have matrix rank six. Their common radical is `P=span(x,y)=span(x,z)`. In particular x belongs to each radical. The same facts hold for all twenty-one FLAG inputs; `data.json` lists their unchanged canonical radical bases and explicit regular pairs. The verifier reconstructs each actual 3×3 matrix contraction and its full radical independently.

No pencil tensor-rank lower bound is used in the upper-ten proof. Only these two rank-six matrix contractions and their radical membership are needed.

## Direct strict regular-point floors when k>=8

Set `k=B(x)` and let `R={t in J:b_t(x)=0}`. Then `|R|=13−k` because every B factor on I annihilates x. Suppose k>=8, so |R|<=5. We prove that all four full opposite weights `A(y),A(z),C(y),C(z)` are at least seven.

Their actual matrix-rank floor is six. Suppose for example A(y)=6. A tight six-term rank-six matrix factorization has linearly independent B columns and C columns, and every such column annihilates the radical of M_y.

If u(y)=1, all five I slots belong to this tight active set. Their B columns have the nontrivial all-ones relation `sum_I b_t=0`. This contradicts independence of the six active B columns.

If u(y)=0, all six active A slots belong to J. Tightness makes their B columns annihilate the radical of M_y, and hence x. Thus all six slots belong to R, whose size is at most five. This is impossible.

Both cases exclude A(y)=6; therefore A(y)>=7. Replace y by z or exchange A,C to obtain all four assertions. This direct proof remains valid at k=8,9,10; the upper-bound contradiction uses only k>=11. It never assumes the previously proved global strict-commuting theorem.

## Opposite inside counts are at least seven

On J, both opposite families annihilate x. Thus their evaluation vectors at y and z=y+x coincide. Let a and c be their respective inside counts on J. The common I restrictions give the exact full weights

`A(y),A(z) = a+5u(y), a+5(1−u(y))`,

`C(y),C(z) = c+5v(y), c+5(1−v(y))`.

One member of each pair equals its inside count, and both members are at least seven by the preceding paragraph. Consequently **a,c>=7**, for any k>=8. The two inside evaluation vectors coincide at y and z, not merely their counts.

## The selected family cannot have regular weight seven

Suppose B(y)=7. All seven selected active slots lie in J because the I factors of B vanish on W. The rank-six contraction is a sum of these seven rank-one matrices A_t C_t^T.

For a rank-d matrix factored through d+1 columns, both factor matrices have rank at least d. Sylvester's inequality says their ranks sum to at most 2d+1. At least one factor matrix therefore has rank exactly d and its image equals the image of the contraction. For a symmetric contraction, every column in that family annihilates its radical.

Apply this with d=6. One of A,C annihilates y on every one of the seven selected active slots, since y belongs to the actual radical. Its inside J count at y is at most `13−7=6`. This contradicts the lower bound seven just proved. Thus B(y) is not seven; the same argument excludes B(z)=7.

No assumption about the other selected regular weight is involved. This is the short hand obstruction first detected by the finite near-domain diagnostic; none of that diagnostic's 64 choices or linear separators is needed here.

## The selected family cannot have regular weight six

Suppose B(y)=6 and write S for its six active slots, all contained in J. Tightness makes both A and C annihilate the radical P on S. In particular they vanish at x,y,z on every S slot.

Put `T=J\S`, so |T|=7. The opposite inside counts at y and z are at least seven, while the six S evaluations are zero. Therefore all seven T slots evaluate one in **both** A and C at both y and z. The complete opposite evaluation pattern on J is now determined: zero on S, one on T.

Exactly one of u(y),u(z) is zero. Choose that regular input w. The full A-active set at w is then exactly T: A vanishes on I and S and is one on all seven T slots. Thus A(w)=7, a seven-term factorization of the actual rank-six contraction M_w.

The same near-matrix argument forces either all B_T or all C_T columns to annihilate the radical of M_w. The C alternative is impossible: every C_T(w) is one, whereas w belongs to that radical. Hence all B_T columns annihilate the radical, which contains x. So B_T(x)=0.

The B factors on I already vanish at x. All B(x)-active slots must consequently lie in S, and k<=|S|=6. This contradicts k>=8. Therefore B(y) cannot equal six. Interchanging y,z proves the same for B(z).

This proof uses every full factor only through the stated evaluations and exact contraction ranks. Zero or repeated original factors cause no exception. The four choices of u(y),v(y) are recorded explicitly in data; no extension coordinate is fixed.

## Universal upper ten, then the exact-ten composition

To prove the new upper bound, suppose for a contradiction that k>=11. All preceding conditional arguments apply. The actual rank-six floor, together with the exclusions of selected weights six and seven, gives

`B(y)>=8, B(z)>=8`.

For any binary factor family, every nonzero restriction to a two-dimensional plane evaluates one at exactly two of its three nonzero points. Hence

`k+B(y)+B(z)=2 live_B(P)`.

Since P is contained in W, `live_B(P)<=live_B(W)=13`. It follows that `k+16<=26`, or k<=10, a contradiction. This proves **B(x)<=10 without assuming any lower bound on k**.

For the exact-ten corollary, invoke the independently reviewed analytic lower bound k>=10. Then k=10. The conditional regular-point argument still applies because k>=8, so both regular weights are at least eight. Their sum is at most sixteen by the same plane identity. They are therefore both exactly eight, and `live_B(P)=13`.

There are thirteen J slots. Their evaluation patterns on `(x,y)` have respective multiplicities

`(0,0):0, (1,0):5, (0,1):3, (1,1):5`.

This follows either from the three point weights (10,8,8) or from solving the three binary support equations. In particular all three x-inactive J slots have pattern (0,1), so evaluate one at both regular inputs y,z. This supplies a compact starting cover for the remaining middle-ten branch; no middle-ten completion is excluded by the present theorem.

## Prospective positive guard and status

For the padded eighteen-slot model, the new upper bound yields the positive guard

`live_B(W)>=14 OR inactive_B(x)>=8`.

Its scope is every actual FLAG direction and every factor mode. This is one valid mathematical form, not the parent's frozen emitter. For the parent's chosen point-only circuit, use the already proved two-fives profile: if A(x)=C(x)=5, then B is the minimum thirteen-live family. Therefore the emitted guard is `A(x)!=5 OR C(x)!=5 OR inactive_B(x)>=8`, expanded as the five positive literals `inactive_A>=14 OR active_A>=6 OR inactive_C>=14 OR active_C>=6 OR inactive_B>=8`. There are 21×3 instances. This uses the existing point counters and adds no live-fourteen counter. Agent1 owns its circuit emission and Agent3 owns the actual theorem/CNF bridge; this directory admits no production constraints.

Run `PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/flag_minimal_live13_middle_ten18/verify.py`. The replay checks all twenty-one actual regular pairs, 4,032 direct contraction entries, the twelve direct strict-support cases, all near factor-rank alternatives, the four complete common-I evaluation choices, and the final unique point-weight/multiplicity counts. It calls no solver.

- Data SHA256: `ef958372f5c7c78f8abb2e3ee78687cf3d4da003c669570087acd60b621a21c9`.
- Verifier SHA256: `7ab057ac7b50fea029ade78fc1ea932c9d854659485ae51b357b3aad25326d8a`.

Own replay passed in 0.134 seconds. Independent review passed in 0.727 seconds; see [INDEPENDENT_REVIEW.md](INDEPENDENT_REVIEW.md) and [independent_audit.json](independent_audit.json). Formalization is pending. The twenty-code middle-twelve cover, its two parent-verified representative refutations, and the 64-choice near-domain certificates remain unchanged as independent corroboration. Their numerical or formal completeness is not used in the hand proof above. The global certified interval remains 18–19.
