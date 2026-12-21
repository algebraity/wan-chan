# Thirty-five complete full remainder domains in SEM12 point six

Let an ordinary at-most-eighteen-term decomposition of the actual sl3(F2) tensor have selected B twelve-live on the radical W of semisimple x and selected point weight six. Use I,J,K6,R6 as in the [remainder-rank theorem](../semisimple_minimal12_six_remainder_ranks18/README.md). Define actual full covector subspaces

`N=Ann(W)` (dimension four),

`D=span{tau(w1,w2,-): w1,w2 in W}` (dimension three).

Then **both** full opposite remainder spans have the form

`span(A_R)=D direct_sum E_A`, `span(C_R)=D direct_sum E_C`,

where E_A,E_C are subspaces of N of dimension zero, one or two. In particular both remainder ranks are between three and five. The two E spaces are retained independently and may coincide.

For a finite domain cover, enlarge either E to a two-plane in N. There are exactly **35** such two-planes. Consequently all six full A_R factors lie in one of 35 explicitly listed five-dimensional spaces D+E, and the full C_R factors lie in an independently chosen one of the same 35 spaces. This includes ranks three and four, zero projected factors and all full lifts. There is no normalization of a mode or chosen complement of a factor space.

## The fixed actual image

For every nonzero covector alpha in W* annihilating x, put H=ker(alpha). The actual flattening image of

`tau(W,H,V)` in the full last-factor dual V* is exactly D.

In particular D has dimension three, its restriction to W has rank three, and D intersect N is zero. Also D and N both annihilate x, so

`Ann(x)=D direct_sum N`.

These are literal actual-input statements. The data checks all twenty-eight semisimple radicals and all seven eligible H per radical, constructing covectors from the actual eight output coefficients. The equality is proved by span checks of complete linear bases, not a projected-rank inference.

## Why every remainder span contains D

The active-line theorem gives A_K|W in a nonzero line alpha. On W_B x H_A x V_C, all I terms vanish because B_I|W=0 and all K terms vanish because A_K|H=0. The six R terms alone therefore generate this entire actual restriction. Its full third-factor flattening image D must lie in span(C_R). Exchanging A and C proves D subset span(A_R).

Every opposite J column annihilates x by minimality of the twelve-term SEM restriction, so its remainder span lies in Ann(x). The previously proved full-rank bound gives remainder rank at most five. For either S=span(A_R) or span(C_R), use Ann(x)=D direct_sum N and D subset S. Subtracting the D component of any s in S leaves an element of S intersect N. Thus

`S=D direct_sum (S intersect N)`,

with dim(S intersect N)=dim(S)-3 at most two. This establishes the full-coordinate structure. It does not assert that S has dimension exactly five.

## Complete finite domain cover

In each actual N basis, all nonzero vectors are represented by the fifteen nonzero four-bit coordinate vectors. Their 35 unordered triples {u,v,u+v} are exactly the two-planes. Every zero subspace and every one-dimensional subspace extends to at least one listed plane (a fixed line extends in seven ways). The verifier lists all 35 full five-spaces D+E and checks each has 32 vectors, contains D, lies in Ann(x), and intersects N exactly in E.

The original six factors in a remainder all use a single common domain from the appropriate list, because the list is chosen to contain their whole span. The choices for A and C are independent. They do not fix individual factors or require full rank five. Any later finite obstruction must still cover all ordered domain choices and all other full tensor equations.

This theorem and its finite cover use no FLAG-five exclusion, minimum-six premise, global lower bound eighteen or original nonzero/distinct-factor hypothesis. They supply necessary domains rather than a negative result for the point-six branch. Independent review and Lean composition are pending. No solver or production change is involved.

Independent review passes (4.167s), including all 1,428 full remainder spans of ranks three through five and every possible plane enlargement. Root mathematical read and primary/peer replay passes (4.759801s). Frozen primary artifacts and original receipts are unchanged; Lean composition remains pending.
