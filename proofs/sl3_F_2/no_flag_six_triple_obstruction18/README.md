# A minimum-six family with a six-triple must have a flag weight-six input

For an actual ordinary eighteen-term sl3(F2) decomposition, a selected family
of minimum six that contains any six-triple MUST have a rank-four flag input
of weight six. Equivalently a minimum-six family with no flag weight six is
triangle-free, odd, and belongs to one of the two remaining semisimple-anchored
code branches in `no_flag_min6_branch18`.

This excludes the EVEN87-column escape from that package. It does not exclude
the odd semisimple weight-six branches or prove rank nineteen. The result is
an analytic composition awaiting independent audit and Lean formalization.

## The inherited even profile and the remaining regular low inputs

Assume minimum six, no flag weight six and some six-triple. The independently
reviewed `residual_triangle_gap18` proof forces all28 semisimple inputs to have
weight six, all21 flag inputs to have weight eight, and the selected code to
be even. Its18 nonzero columns lie in three raw covector incidence classes:

    class8: 21 possible covectors, semisimple incidence8;
    class12:42 possible covectors, semisimple incidence12;
    class14:24 possible covectors, semisimple incidence14.

Their selected count profiles, counting multiplicity, are

    (n8,n12,n14)=(12,6,0),(13,3,2),(14,0,4).

Every actual six-triple is one of the28 semisimple cubic-core planes. No regular
weight-six input participates in any six-triple. Of the182 non-special regular
inputs,126 occur in an eligible plane with TWO semisimple points. Since all
semisimple points have weight six, none of these126 can be low: it would create
a prohibited regular incident triple. The remaining56 are precisely the
actual order-three matrices, characterized by X^3=I in the trace-zero space.
Thus all additional low inputs form an isolated set I inside these56 points.
Write s=A6=28+|I|. There are exactly28 six-triple planes and84 unordered pairs
of weight-six words at distance six; every other such pair has distance at
least eight.

## Coordinate puncturing bounds the number of low words

For one selected code coordinate, let m be the number of weight-six words
that have a one there, and e the number of their distance-six pairs.
Puncturing this common-one coordinate gives m length17 words of weight five.
Let z_j be their one-count in punctured coordinate j. Then sum z_j=5m, and

    8*binom(m,2)-2e <= sum_j z_j(m-z_j)
                            =5m^2-sum_j z_j^2.

For integer counts with sum5m, the minimum of sum z_j^2 is the balanced value
Q(17,5m): write5m=17q+r and use Q=(17-r)q^2+r(q+1)^2. It satisfies

    Q(17,5m) >= m^2+12m-74.

Here is a full proof of this last scalar inequality. Cauchy's identity gives
17Q>=(5m)^2. For m<=10 the difference
8m^2-204m+1258=(m-10)(8m-124)+18 is nonnegative; for m>=16 it equals
(m-16)(8m-76)+42 and is nonnegative. These establish the claim in those
ranges. For m=11,12,13,14,15 the balanced values are respectively
181,216,251,290,335, at least179,214,251,290,331. This covers every
nonnegative integer m. Therefore the preceding distance inequality gives

    e >= 4m-37.

All distance-six pairs belong to the semisimple cubic core. In each of its
planes a coordinate is either zero on all three points or one on exactly
two, contributing one common-one pair. Since each semisimple vertex belongs
to three core planes, a raw coordinate with semisimple incidence h has

    e=3h/2.

The three allowed classes have e=12,18,21, hence m<=12,13,14 respectively.
Summing over18 coordinates, with sum m=6s, bounds6s by222,223 or224 for the
three profiles. Consequently s<=37.

## Exact even moments leave only two distributions

Let Bj count j-column zero-sum subsets, equivalently dual weight-j words.
The code has dimension eight, full support and even weights. The exact cubic
character-moment identity from `triangle_free_min6_residual18` gives

    A6=36+8B2+4B3+A14+4A16+10A18.

Since A6<=37, all terms are nonnegative integers. Hence B2=B3=0,
A16=A18=0 and A14=t in{0,1}, with A6=36+t. Total codeword count256,
first moment2304 and second Krawtchouk moment zero then determine

    A6=36+t, A8=117-4t, A10=36+6t, A12=66-4t, A14=t.

The fourth Krawtchouk moment evaluates to B4=t. Thus t=0 has no dual
relations of weights one through four; t=1 has exactly one dual relation
R of weight four and exactly one primal word d of weight fourteen.
These conclusions are exact moment identities, not catalogue observations.

## Conditional moments rule out t=1

Fix a selected coordinate a. Let r_a=1 if it belongs to the unique dual
four-relation R and zero otherwise; when t=0 put r_a=0. Let d_a be the value
of the unique weight-fourteen word there, or zero when t=0.

Nonzero/distinct columns and B3=0 make every triple of distinct columns
independent. A four-column set is dependent exactly when it is R. Summing
products of independent binary evaluations over all256 inputs gives the
conditional moments

    sum f_a=128,
    sum f_a*w=1216,
    sum f_a*binom(w,2)=5440,
    sum f_a*binom(w,3)=15232+16r_a.

The constants follow by counting subsets containing a and not containing a:
17*64+128;17*64+binom(17,2)*32; and
binom(17,2)*32+binom(17,3)*16. A four-column dependence contributes32
instead of16, since its even relation permits all four evaluations one.

Apply P(w)=-(w-8)(w-10)(w-12)/48, which is
20-89w/16+9binom(w,2)/8-binom(w,3)/8. Its active-coordinate sum is
m_a-d_a, while the conditional moment expression equals12-2r_a. Thus

    m_a=12-2r_a+d_a.

No class14 column can occur because its28-semisimple contribution alone is14,
whereas this formula gives at most13. Therefore n14=0 and the profile is
(n8,n12)=(12,6). A class12 column cannot belong to R, since then m<=11
but its semisimple contribution is12. Thus R lies in four class8 columns.
For each of the remaining EIGHT class8 columns, r=0 and m=12+d. The
coordinate-puncturing bound m<=12 forces d=0 on all eight. But a length18
word of weight fourteen has only four zero positions. Contradiction.

## The t=0 distribution forces an impossible affine cube

When t=0 the same conditional formula gives m=12 at EVERY coordinate.
Class14 again cannot occur, so the profile is12 class8 and6 class12 columns.
Each class12 coordinate is already one on twelve semisimple low inputs.
It is therefore zero on every additional low input in I, which has size eight.
Thus all six class12 columns annihilate I.

These six columns have span dimension at least four. Otherwise their common
kernel has dimension at least five; puncture the six zero coordinates on
that kernel to obtain a binary code of length12, dimension at least five and
minimum at least six. This violates the Griesmer lower bound
6+3+2+1+1=13. The bound here follows directly by repeated residual projection:
for a minimum-weight delta word, puncturing its delta positions has kernel
its one-dimensional span and residual minimum at least ceil(delta/2), since
the two lifts have total weight delta+2w_residual and both weigh at least
delta. Induction gives length at least sum ceil(delta/2^i), and delta>=6
only strengthens the displayed13 bound.

Hence their common kernel K has dimension at most four. The eight-element
set I is sum-free because its regular inputs are isolated in the six-triple
hypergraph. A sum-free subset has size at most half its binary group. Thus
K has dimension exactly four and I is a half-size sum-free set, an affine
hyperplane in K. The explicit elementary proof of that half-size statement
is in `selected_rank4_radical_live18`: translation by any selected point
sends the set to its complement and its complement is the translation
stabilizer. Therefore I is an affine three-dimensional cube.

But no affine three-cube in the56 actual order-three directions can be
annihilated by ANY class12 covector. The finite witness reduces this to one
canonical covector6. Forty-two explicit invertible linear transports preserve
the56-point set and pull covector6 back to every class12 covector. Its
annihilator contains exactly24 order-three points. Every one of their10,626
four-element subsets is tested: four affinely independent points generate
a unique eight-point cube, and none is wholly contained in that24-point set.
Every affine three-cube has such an independent four-subset. Thus the finite
check is complete. Since the six selected class12 columns annihilate I,
this contradicts even one of those covectors. The t=0 case is impossible.

## Result and verification scope

Both possible even distributions are excluded. Therefore a minimum-six
selected family with no flag weight six cannot contain a six-triple.
Combining the earlier residual/lift classification and intrinsic high-rank-four
obstructions, such a family must be in the ODD two-code branch and have a
semisimple weight-six input. The four complete semisimple anchor cases remain
unresolved. No unconditional global minimum-six premise is asserted.

The verifier checks the scalar bound, exact global and conditional moments,
all allowed incidence classes, the126/56 regular split, the canonical
24-point cube check and all42 explicit linear transports. It supplies static
hash-pinned inputs for independent/formal replay. It calls no solver and
uses no code catalogue. The global tensor-rank interval stays18–19.
