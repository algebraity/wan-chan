# Every central SEM three-space has ordinary tensor rank at least ten

Let x be any semisimple rank-four input of the actual sl3(F2) trace tensor, and W its four-dimensional radical. For every three-dimensional E with x in E contained in W, the ordinary rank of tau restricted to E times V times V is at least ten. Symmetry gives the same assertion in each mode. There are28 times7=196 actual centered spaces. This is a standalone local restriction theorem: it uses the certified actual pencil bounds but no SEM12 exclusion, FLAG live bound, global optimality or at-most-eighteen premise.

Of the196 spaces,112 already contain a certified rank-ten pencil. The remaining84 are actual images of E0=span(4,64,128) at x0=64. The84 full eight-dimensional maps and their inverses are stored and checked on all512 physical tensor coefficients. They cover exactly the remaining actual spaces. The proof uses actual tensor automorphisms, rather than a hypothetical change of basis of an arbitrary subspace.

## Exactly five possible nine-term first lists

Suppose the restriction at E0 has an ordinary expression of length at most nine. Pad zero products if needed and assign every first factor a nonzero E0 covector. This preserves every possible expression, including zero products and repeated factors. Write n1 through n7 for the multiplicities of its seven nonzero first covectors.

The seven actual point matrix ranks are(4,4,6,4,4,4,4). The seven actual pencil lower bounds, indexed by their nonzero normal covector, are(6,8,8,8,6,8,8). Thus n_q<=9 minus the corresponding pencil bound. The actual point ranks give the additional seven support inequalities. Exhausting these small integer bounds with sum n_q=9 leaves exactly:

| Case | n1 through n7 |
|---|---|
|0|1,1,1,1,3,1,1|
|1|2,1,1,0,3,1,1|
|2|2,1,1,1,2,1,1|
|3|3,1,1,0,2,1,1|
|4|3,1,1,1,1,1,1|

At every point where its support count equals the actual matrix rank, tightness puts both full opposite factors of every active term in the full actual slice image. Intersecting these necessary images gives the complete opposite domains used below. No quotient factor, full extension or original ordinary coordinate is omitted. Sorting moves whole terms.

## Three single-slot minor contradictions

In cases0,2,4 there is exactly one slot with first covector4. Write its full physical opposite product as the eight-by-eight rank-at-most-one matrix X. Three original tensor coefficients, at first input128 and opposite coordinate pairs(0,2),(2,0),(2,2), force

`X[0,2]=1, X[2,0]=1, X[2,2]=0`.

All other slots vanish in these coefficients by their exact tight domains. The checker verifies these literal coefficient identities in the full rectangular domain bases. The physical minor on rows and columns0,2 therefore has the form `[[s,1],[1,0]]`, with determinant one. An ordinary product matrix, including a zero product, has every two-by-two minor zero. Contradiction. The free entry s is not fixed, and no Boolean square reduction is used.

## Two complete near-slice covers

In cases1 and3, the physical input68=4+64 is regular of matrix rank six and has exactly seven active first factors. In any rank-six seven-product matrix factorization, the two active opposite radical restriction ranks p,q satisfy p+q<=1. This follows from the full image inclusions and Sylvester's rank inequality. Consequently one of those two restrictions is zero.

For each of these two complete possibilities, intersect the active full factor domains with Ann(radical(68)). If the first opposite side is zero, the original coefficient at(128,2,0) becomes zero although the actual value is one. If the third side is zero, the coefficient at(128,0,2) does so. These are four literal linear contradictions, with every full lift preserved. Both-zero factors lie in the cover as well. No nonzero opposite line or activity assumption is added.

The five first-list cases thus give three one-minor leaves and four linear leaves, with just two binary case splits. Every nine-term expression is impossible. Transport proves the result for all84 remaining spaces; the earlier pencil bounds give the other112.

## Verification and scope

Run `python -B proofs/sl3_F_2/semisimple_central_hyperplane_lower10_F2/verify.py` after the manifest is frozen. It independently reconstructs all actual point matrices and radicals, enumerates all196 spaces and all five first lists, checks the literal domain/coefficient identities, all84 full transports and all six tensor mode permutations. The only mathematical ancestor used is the established actual pencil bound. Separate independent review and Lean composition are recorded independently.

The initial bounded local queries are not proof premises. Their CNFs and strict LRAT certificates remain in anonymous RAM for separate review. The analytic proof above contains no solver result or CDCL history. It is a binary finite cover and does not establish an extension-field lower bound. No local rank-ten upper bound or global tensor rank is claimed; the certified global ordinary interval remains18–19.
