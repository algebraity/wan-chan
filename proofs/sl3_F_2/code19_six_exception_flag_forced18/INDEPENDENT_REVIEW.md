# Independent review of the Code19 six-exception flag-forcing case

The conditional flag-forcing theorem passes mathematical review, the short
Segre proof, and independent static/finite replay. For the exact rank-four low
set E={1,6,11,12,18,21}, at least one exceptional point must be a FLAG. This
excludes this case under a no-FLAG-weight-six premise. It is not a universal
elimination of the exceptional set, a higher global low-count theorem, or an
ordinary rank-nineteen result. All six E points are assumed rank four and all
other selected weight-six inputs rank six; opposite-code minimum distance
and original free-pair independence are not assumed.

## Domain certificates and finite geometry

All eighteen opposite domains are independently reconstructed from retained
active selected inputs, including the displayed bases and their annihilators.
The complete 262 ordered basis products give the broad homogeneous domain-
matrix relaxation. It includes zero, dependent and unconstrained opposite
pairs. All 1088 symmetry/alternation rows are reconstructed from independent
tensor arithmetic, and all 144 scalar XOR certificates pass direct replay.
The three radical vectors in each of the six contractions are independent.
Their rank-at-most-five consequence makes those nonzero contractions rank
four under the actual rank-four/rank-six classification. Together with input1
in E, they give exactly the displayed rank-four three-space K.

The complete actual fourteen-space list is inherited from the independently
reviewed pinned capacity package. Every one of its 56(space,SEM-point) pairs
has an explicit normalization. The audit reconstructs each conjugating-matrix
action, checks its displayed inverse input map in both directions, checks
space and point transport and preservation of all 28 SEM points, and checks
all 28,672 tensor cells across the 56 maps. This proves that the normalization
preserves the needed physical tensor and type properties; it is not a guessed
complete GL8 normalization.

Every one of the 3,096 canonical(k,b,c) cases is independently covered exactly
once. The conditions k in K0 minus {0,a}, b,c SEM outside K0, and c outside
span(K0,b) are checked directly. Every failure is a nonzero entry of X squared
plus X at one of the last three exceptional points. The images of source226
need not be enumerated: they only complete the already fixed three-space,
while the source rank-five basis makes b,c independent modulo it.

The positive partial map is independently rebuilt on all twelve necessary
rank-four points. Its five images are independent and its exceptional set has
exactly two FLAG points. This is a geometrical control, not a tensor algorithm;
it confirms that the present conclusion retains the no-FLAG scope.

## Short Segre proof

[SEGRE_PROOF.md](SEGRE_PROOF.md) also passes independent mathematical review.
The complete binary Segre geometry makes K a fixed-column or fixed-covector
ruling; transposition swaps those families and preserves the matrix-type
conditions and addition relations. Thus assume its fixed column is u.
The source basis [1,30,226,6,11] has rank five, so a,k are independent in K
and b,c are independent modulo K. The displayed relations for d,e,f are
checked directly in the binary source coordinates. They put b,c,d,e outside K.

If k is FLAG, the SEM pairs(c,f) and(d,e) summing to k must share a ruling.
Sharing k's column would put c or d in K, so they share its covector v_k.
Consequently c+d is a FLAG with covector v_k. The SEM pair(a,b) has the same
sum and cannot share column u because b is outside K. It therefore shares
v_a. Uniqueness of the nonzero binary rank-one covector gives v_a=v_k, contrary
to their evaluations one and zero on u. All differences used here are nonzero
by source injectivity.

If k is SEM, the triples(c,f,k) and(d,e,k) are biorthogonal SEM planes because
a SEM pair sharing a ruling has FLAG sum. The covectors of c,d annihilate u,
so their idempotent matrices act as identity on u. Their sum kills u. The SEM
matrix a in the fixed-u ruling kills u as well; c+d=a+b therefore forces b to
kill u. The kernel of a SEM matrix I+s t-transpose is exactly span(s), so b's
column is u and b lies in K, again a contradiction. Both possible types of
k are covered. No normalization or 3,096-case leaf is logically needed for
this short argument once the binary Segre lemmas are formally established.

## Replay and scope

[independent_audit.py](independent_audit.py) imports only earlier independent
tensor and packed-matrix helpers, no analytic generator or nullspace routine.
It calls no solver and leaves all frozen primary data and source unchanged.
Replay passed in 1.463597 seconds and writes
[independent_audit.json](independent_audit.json).
Pinned data is
`5d61e434179a1ccd4bb277003c1cb6859f2398a47a4dae26d0449a0d4dc5a6a4`;
source is
`55958bd00a0c6e1a2a41550579cdd7906d1e155a55748eb732fe983de8d76ee2`;
the independent audit is
`e8edd9acd447c607fa986c329f6a60ae50cabc1ec930f0bd01965220093b6726`.

The actual-space completeness, binary parameter uniqueness and numerical
leaf are not transferred to an algebraic closure. The short matrix identities
hold under their stated characteristic-two hypotheses but do not supply a
global extension-field tensor bound. Formal composition and production
admission remain pending; the certified ordinary interval is 18–19.
