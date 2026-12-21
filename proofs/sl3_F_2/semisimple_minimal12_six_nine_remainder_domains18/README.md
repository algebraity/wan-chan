# Nine exact full remainder spans in SEM12 point six

Use the ordinary at-most-eighteen SEM12 point-six notation: selected B has twelve radical-live slots J at semisimple x, K6 is selected x-active, R6=J minus K, and I6 is outside. The [exact-five remainder theorem](../semisimple_minimal12_six_remainders_exact5_18/README.md) gives both full opposite remainder ranks exactly five. The fixed actual three-space D=span(tau(W,W,-)) lies in both remainder spans, and N=Ann(W) has dimension four.

There are exactly **nine** possible full spans for either remainder. Each is

`S_y=D+Ann(W_y)`,

where y runs over the nine actual rank-four inputs in W minus {0,x}. Equivalently

`S_y=D direct_sum E_y`, `E_y=Ann(W) intersect Ann(W_y)`.

All nine E_y are distinct two-planes in N. Thus this sharpens the complete 35-domain cover to nine **exact** five-dimensional spans, retaining every full factor extension.

The active line and the opposite remainder span are coupled. If alpha is the active A_K radical line and H_A is the full outside A_I kernel, the unique nonzero point

`y_A=H_A intersect ker(alpha)`

determines **C_R**, not A_R: `span(C_R)=S_(y_A)`, with `alpha(y_A)=0`. There are 27 possible ordered active-A-line/opposite-C-span choices. The active C_K line similarly determines the A_R span. Opposite roles must not be interchanged when applying this cover. Both choices remain independent subject to these relations and the original tensor equations.

## Exact span from the kernel-point matrix slice

The outside full-rank-six theorem gives H_A a two-plane in W avoiding x, and alpha is nonzero on H_A. Therefore y_A is nonzero and differs from x. All A_I and A_K columns vanish there, so the full actual contraction M_(y_A) is generated solely by the six R terms. Its last-factor image Ann(W_(y_A)) lies in span(C_R).

Also D lies in span(C_R), and evaluation at y_A is nonzero on D: the common kernel of D restricted to W is exactly span(x). Since Ann(W_(y_A)) annihilates y_A, these two subspaces together have dimension at least rank(M_(y_A))+1. The remainder upper bound five and actual matrix floor four imply rank(M_(y_A))=4 and rank(C_R)=5. This is the short exact-five proof, with no cross-mode tight-six step required.

Thus `Ann(W_(y_A))+D` is a five-space contained in the five-space span(C_R), proving equality. The actual radical intersection has dimension two for every possible y_A in this finite set. Consequently `E=Ann(W) intersect Ann(W_(y_A))` has dimension two. It is contained in span(C_R) intersect N, also dimension two, so they are equal. Exchanging A and C proves the other span statement.

This proof needs no FLAG-five result, minimum-six condition, global lower-eighteen or original nonzero/distinctness ansatz. It fixes no individual remainder column or full coordinate extension.

## Complete actual coverage

The verifier reconstructs all 28 semisimple radicals and their nine eligible rank-four points. It checks all 252 radical intersections, actual image containments, fixed D+Ann(W_y) spans and exact matches to the previous 35-domain list. It verifies that all nine spans are distinct in each radical.

It then exhausts all seven nonzero active lines annihilating x. For each y, exactly three annihilate y, giving 27 ordered line/opposite-span pairs. All four outside two-planes producing each line/y pair are explicitly retained; these reproduce exactly the 108 admissible physical H/line pairs per semisimple input, or 3,024 total. This retains all full outside kernels rather than assuming an unspecified independent normalization.

For canonical x=64 with W basis [1,4,64,128], the nine y values are [1,4,69,128,129,132,192,193,196]. Their indices in the original 35-domain list are [7,3,17,1,13,5,9,11,15]. No quotient-only positive pattern is promoted to a full tensor algorithm. Further negative proofs must cover all ordered coupled choices and all original factor and tensor equations.

Independent review and Lean composition are pending. All previous frozen packages remain unchanged. No solver or production action is involved.
