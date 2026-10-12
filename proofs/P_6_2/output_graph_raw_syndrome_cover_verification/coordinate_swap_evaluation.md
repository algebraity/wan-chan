# Evaluating coordinate permutations on singleton words

This result changes only the evaluation of the saved coordinate permutations.
Its conclusion is equality with the existing `HeavyShapeCover.imageWord`, so
every original domain, transport, block-order and size predicate remains intact.
It adds no restriction to a code or polynomial formula.

Let a natural number encode a set by its binary digits. The original
`pointList(w)` selects exactly those integers p with 0 ≤ p < 32 for which digit
p of w is one. For five matrix columns c, `imageWord(c,w)` is the bitwise union
of the singleton bits at `rawAction(c,p)` over those selected p. Digits of w at
indices at least 32 are ignored. Put M = 2^32−1 and first replace w by w AND M.
This initialization is essential for an identity permutation, whose swap list
may be empty.

Fix coordinate indices 0 ≤ a < b < 5, and put δ = 2^b−2^a. Write τ for the
permutation of the integers 0 through 31 that interchanges their coordinate
bits a and b. Partition those 32 integers into three sets: K has equal bits a
and b, L has bit a one and bit b zero, and H has bit a zero and bit b one. Let
K, L and H also denote their characteristic natural-number masks. Define

    swapWord(a,b,w) = (w AND K)
                    OR ((w AND L) << δ)
                    OR ((w AND H) >> δ).

The shift amounts are differences of index values, rather than coordinate
indices. If p is in K, τ(p)=p. If p is in L, τ(p)=p+δ, and if p is in H,
τ(p)=p−δ. All three target values lie between zero and 31.

For any output index v<32, consider the same three cases. If v is in K, only
the first term contributes, with digit w[v]. If v is in L, only the shifted H
term contributes, with digit w[v+δ]. If v is in H, then δ≤v and only the shifted
L term contributes, with digit w[v−δ]. These are exactly w[τ(v)], since τ is
an involution. The disjointness follows from the displayed source/target
partition. At indices v≥32 all three result digits are zero: the unchanged
term is confined to K, and each shifted selected index is the image τ(p) of a
p<32. Therefore the entire natural number is the characteristic word of the
image under τ of the original selected set. This proof applies to arbitrary
natural w, including words with higher digits, because the three masks discard
those digits.

A coordinate permutation σ of five positions acts on points p by moving each
input coordinate i to σ(i). Starting from the identity permutation, fix its
images at positions i=0,1,2,3 in order. If its current image at i differs from
σ(i), left-compose with the transposition of those two image positions. This
leaves every previously fixed image unchanged: injectivity excludes σ(i) from
the previous images, and the current image at i is also distinct from them.
After these four steps the last image is forced by bijectivity. Thus every σ
is a chronological product of at most four coordinate transpositions. Applying
`swapWord` in that same chronological order moves the original support by σ.
The initial mask M makes this statement valid even when the list is empty.

For each saved map, a certificate must bind its exact five columns to that
chronological product. It is sufficient to check their actual point actions
agree at all 32 points. The accompanying finite data also checks that the
columns are a permutation of [1,2,4,8,16], every swap has a<b<5, and the swap
list has length at most four. The permutation assertion is a separate finite
fact; the existing `coordinateMapCheck` alone is not used to infer it.

Let `swapEval(c,w)` start with w AND M and then apply the certified swaps for
c. The preceding support calculation and the actual 32-point equality give,
for every natural w,

    swapEval(c,w) = imageWord(c,w).

Indeed, both words have exactly the same selected image points and no digits
outside the common finite image. The natural-number extensionality theorem for
binary digits, or equivalently `MaskSets.child_mem`, gives equality of words.
Substitute this equality in the unchanged transport comparison. All map-index
and target-index bounds stay present; all other branches and every strictness,
size and boundary comparison are unchanged. Consequently Boolean acceptance
using the swap evaluator implies the identical original record and block
acceptance, provided the explicit map certificate and exact saved-map getter
binding have been checked. Concrete finite kernel acceptance of those added
bindings is required before this evaluation can replace any existing checker.
