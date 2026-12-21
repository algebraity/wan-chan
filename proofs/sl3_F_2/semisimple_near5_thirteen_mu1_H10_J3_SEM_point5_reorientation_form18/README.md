# Exact reciprocal orientation at the low semisimple point in the H10 J3 case

This is a complete proof-only necessary-form specification, written before
clean code. It concerns only the mixed-rank J3 case of the precise binary
H10/G3 form, when the low semisimple point has source A weight five. It does
not exclude this case or H10. Its use of the whole-H9 frontier is conditional
on that master completing its final gate and restoring its historical
receipts. No accepted finite, actual Lean, admission, global or field-
extension result is claimed by this document.

## Keep the original factors and the three physical points

Let the original source, selected and other families be A,B,C at a
semisimple point x. Let I be the five original A(x)-active slots. The full
original B_I span N_x=Ann(W_x), with W_x=radical(x), and have unique nonzero
kernel word P. In the precise mu-one form, `C_i(x)=P_i` for i in I. Let
H consist of the ten original selected-live slots with C_h(x)=1, and let G
be the remaining three slots, with C_G(x)=0. All A_H and A_G kill x.

Assume the previously derived H10 ranks `s=rank(full A_H)=6` and
`b=rank(B_H|W_x)=4`. Put S=span(full A_H) and E=Ann(S). The case here has
E=span{x,y}=span{x,z}, where y is an actual semisimple rank-four point,
z=x+y has actual contraction rank six, and the actual full-third image

`Q=span{tau(y,w,-):w in W_x}`

has dimension three. In particular all original G first values at both y
and z are one: their three projected products must have rank three to
supply this actual image. The same original full C_G form a basis of Q.

Assume A(y)=5. Every H first factor kills E. All I first factors take value
one at x, so their values at y,z complement, while the three G values are
one at both. Therefore I splits into two ORIGINAL subsets

`I_y={i in I:A_i(y)=1}`, of size two,

`I_z={i in I:A_i(z)=1}`, of size three.

The complete original source supports are consequently

`A(x): I_y union I_z`, weight five;

`A(y): I_y union G`, weight five;

`A(z): I_z union G`, weight six.

No factor is replaced, absorbed, or independently resampled. The point z
is regular and is never used as a semisimple near-five point.

The actual J3 property implies y,z are outside W_x. If y belonged to W_x,
then both independent x and y would be in the kernel of the map
w in W_x maps to tau(y,w,-), giving image dimension at most two. The same
holds for z, since the map for z agrees with that for y on W_x.

## The regular slice is tight in exactly the original six slots

At source first input z the six active original slots are I_z union G.
The actual full contraction has rank six. Therefore their six full B
columns form a basis of N_z=Ann(radical(z)), and the six full C columns
also form a basis of the SAME N_z. In particular all these B and C columns
annihilate z.

The three B_Iz columns lie in N_x as well as N_z. The intersection
K_z=N_x intersect N_z has dimension three. One can read this from the
actual J3 map: its kernel in W_x has dimension one and equals
W_x intersect radical(z), so `dim(W_x+radical(z))=4+2-1=5`.
Thus B_Iz are a basis of K_z, while span(B_G) is a complementary three-space
inside N_z. Consequently

`span(full B_G) intersect N_x={0}`.

This is full-coordinate geometry. It does not identify B_G with C_G or
replace either by a chosen basis of Q.

## The two old I_y middle columns are independent

Suppose instead that the two full B_Iy columns span a line. They cannot
span zero, since the other three original B_Iz could then not span N_x.
Over F2 the two columns are equal and nonzero. Their two-slot relation is
therefore the unique original circuit P of the rank-four five-column B_I
map. Thus P is supported exactly on I_y, and P is zero on I_z.

The original mu-one point identity now gives C_Iz(x)=0. Also C_G(x)=0 by
definition. But the SAME six C_Iz and C_G columns are a basis of N_z by
actual tightness. It would follow that N_z is contained in Ann(x), or
equivalently x belongs to radical(z). This means z commutes with x and
belongs to W_x, contrary to the J3 geometry above.

Hence the two full B_Iy are independent. Combining them with the full
B_G space, whose intersection with N_x is zero, gives

`rank(full B_(I_y union G))=2+3=5`.

This rules out the putative rank-one two-column alternative without
assuming a preferred selected family at the new point.

## Only the selected-C orientation is available at y

The five source-active slots at y are exactly I'=I_y union G. Their full B
span has rank five. Their actual rank-four matrix product and Sylvester
therefore force the opposite full C span to have rank four. It contains
the actual matrix image, so it is exactly N_y=Ann(W_y), with
W_y=radical(y). Every same original C_i in I' annihilates W_y.

The full B_I' span cannot annihilate W_y, since N_y has dimension four.
Thus the only available zero-radical near-five orientation selects the
ORIGINAL C family. The source remains original A at y; the other family
is ORIGINAL B. The established original-factor near-five extraction and
completion-live floor make this selected C family thirteen-live on W_y,
with exact zero set I'. If twelve-live were possible it would be the
separate completed SEM12 alternative, not a freely chosen thirteen-live
assumption.

The exact extraction is the one used in the completed
[semisimple point-five opposite-weight theorem](../semisimple_point5_opposite_point_lower9_18/README.md).
That theorem fixes the full original slots before choosing the zero-radical
family. This argument uses its extraction/completion-live interface, not
a false independent lower bound on both opposite point weights.

## The new mu is one, including the possible even restriction case

It is essential not to infer the new mu merely from nonzero full other
rank. In a near-five orientation mu is evaluation of the common outside
other restriction at the source point; a nonzero even restriction can
still have mu zero. Here that alternative is excluded using the original
I circuit and the tight regular slice.

For every i in I_z, tightness gives B_i(z)=0 and original B_i(x)=0 since
B_I lies in N_x. Hence B_i(y)=B_i(x)+B_i(z)=0. Since the full original B_I
span N_x and y is outside W_x, at least one i in I has B_i(y)=1. It must
lie in I_y, which is a subset of the new original outside set I'.

Thus the new outside OTHER-B point word on I' is nonzero. In the exact
selected-C normal form it equals `mu' P'`, where P' is the unique nonzero
full C_I' kernel word. Therefore mu'=1. This directly excludes every
new mu-zero possibility, including a common restriction that is nonzero
away from y. No assumption that c' itself vanishes is made.

## The new H is exactly the old H, with fixed selected/other roles

The new selected-live complement is

`J'=I_z union H`, of size thirteen.

Its new OTHER point family is original B. The original I_z B values at y
are all zero, so the new inside other-active set H' is contained in the
old H. Once the completed whole-H9 mu-one frontier is available, it applies
to this same original near-five orientation at the actual SEM point y and
gives `|H'|>=10`. Since old H has exactly ten slots, necessarily

`H'=H`, `B_h(y)=1 for EVERY original h in H`,

`G'=I_z`.

This is an equality of original supports, not an approximate count. The
original G3 have moved to the new outside set, and the old I_z3 have moved
to the new G set. The full first span S is unchanged. The new selected
family is old C, and the new other family old B. No MAX11 or selected-own
lower bound at the original x is inferred.

## Further exact circuit consequences, without discarding either case

Let n=tau(x,y,-), a nonzero covector. Evaluating the original C=x matrix
identity in its first input at y kills all H and G terms, giving

`n=sum_(i in I_y) P_i B_i`.

The same identity at x source also gives
`n=sum_(i in I_z) P_i B_i`. Thus n belongs to K_z and the two old circuit
parts agree. The regular tight C basis already shows P is nonzero on I_z.
The newly derived C_I' span N_y, together with C_G(x)=0 and
N_y not contained in Ann(x), shows P is nonzero on I_y as well.

Evaluation at y gives `sum_(I_y) P_i B_i(y)=tau(x,y,y)=0`. Since the
two-slot B_Iy(y) word is nonzero, two cases remain and must both be kept:

- If P has one active I_y slot, that slot has B_i(y)=0 and its full B_i=n;
  the other I_y slot has B_i(y)=1.
- If P is active on both I_y slots, both B_i(y)=1 and their full B columns
  sum to n.

No assumption that P_Iy=11 is allowed. Both cases retain arbitrary original
full first/third lifts subject to the exact identities.

## A shared-H kernel consequence for a separate future test

The original b_H=4 and new G'=3 force rank(C_H|W_y)=4 as well: a nonzero
middle kernel point would leave only three terms for an actual matrix of
rank at least four. At C=x on original W_x and at new other B=y on W_y,
the same ten H slots satisfy the two zero products

`sum_H A_h tensor(B_h|W_x)=0`,

`sum_H A_h tensor(C_h|W_y)=0`.

The full A_H map has rank six, so its four-dimensional kernel is exactly
each of the two restricted row spaces. Therefore those row spaces agree.
Equivalently there is an invertible linear map f:W_x to W_y satisfying

`C_h(f(w))=B_h(w)` for every h and every w in W_x.

On full first × W_x middle × W_y third only H survives: I kills W_x and
G third columns lie in N_y. Its value along the graph of f is
`sum_H A_h B_h(w)^2=sum_H A_h B_h(w)=0` over F2, by the old zero-product
identity evaluated at w. Hence `tau(V,w,f(w))=0` for every w. This implies
`[w,f(w)]=0` because the trace pairing on sl3(F2) is nondegenerate.

The root separately owns the finite commuting-map test. No claim that
every such map is singular, and no resulting negative, is part of this
necessary-form packet. The exact scalar trace obstruction is on the
original input spaces; full H and G factors remain the same throughout.

## Required later gates and limitations

A clean form calibration would authenticate the exact original near-five
extraction/completion-live interface, whole-H9 frontier and actual mixed
rank physical domains. It would check all full I kernel relations with
both I_y circuit cases, tight six-column bases, source/selected/other and
same-H label maps, all actual28 simultaneous input/inverse/dual-covector
transports and all zero/repeated projections before tightness derives
independence. The full required shared-H map must not be replaced by
unrelated maps for individual slots.

This proof does not cover A(y)=4, FLAG y, J2 domains, or every H10 form. It
does not assume an intrinsic rank-nine lower bound for a two-dimensional
pencil. A separate rank-eight pencil can realize the small activity counts
without satisfying all these original full-factor couplings. Actual Lean,
production admission, whole mu-one, global rank and field extensions
remain separate; the binary certified global interval stays18–19.
