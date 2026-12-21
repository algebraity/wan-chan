# A Cartan J2 plane cannot have only two first-active G slots

This complete mathematical specification precedes clean code. The
directory was checked absent before creation. It concerns the three
Cartan two-planes E through a semisimple binary source x in the precise
original I5/H10/G3 mu-one form, and only the case with exactly two original
G first factors nonzero on E. The remaining three-active-G Cartan form
is separate. All gate and input bindings below must be completed before
counting this candidate exclusion.

The parent proposed the reciprocal-frame Cartan reduction. This analytic
work supplied the two-mu-case completion and final original source-image
deficit. This is shared mathematical development, not independent
rediscovery. No finite, Lean, admission, global or extension-field
acceptance is asserted by this proof-only document.

## Same original form and the physical Cartan decomposition

At x keep the full original source, selected and other families A,B,C,
the original source-active set I5, and the original selected-live split
H10/G3 with C_H(x)=1 and C_G(x)=0. The selected B_I span N_x=Ann(W_x)
with rank four and unique kernel word P. Precise mu-one gives

`C_i|W_x=P_i*(c|W_x)`, with c(x)=1.

Every A_H kills E=Ann(span A_H), the physical Cartan two-plane under
consideration; A_G(x)=0. Assume exactly two G slots have first value one
at the non-source points of E. Call them G_on, and denote the remaining
original slot g0. Then A_g0 kills E.

The three nonzero E points x,y,z=x+y are actual SEM inputs of matrix rank
four. Their full dual images admit the actual direct decompositions

`K_y=N_x intersect N_y`, `K_z=N_x intersect N_z`, `Q=N_y intersect N_z`,

`N_x=K_y directsum K_z`,

`N_y=K_y directsum Q`, `N_z=K_z directsum Q`.

All three displayed summands have dimension two and are pairwise
disjoint. The source inverse alternating form omega_x is nondegenerate
on K_y and has K_z as the orthogonal complement of K_y in N_x. The actual
small full-third image tau(y,W_x,-) is Q. These are positive physical
geometry facts for the three Cartan planes and must be calibrated using
actual radicals and full coordinates.

## One of the two points is tight four

Binary activities give

`A(y)+A(z)=5+2*2=9`.

Each actual point matrix has rank four, so the source-activity pair is
(4,5) or (5,4). Label y as its point with A(y)=4, without identifying this
activity choice with an actual input normalization. Both choices must be
retained in the finite role cover. Let I_y be its two active old I slots,
and I_z the other three old I slots. The actual tight source-y expression
has exactly the same four terms I_y union G_on.

On y x W_x x V the old I vanish in the middle and H vanish in the first
slot. The two active G supply the actual image Q2 minimally. Their full
C columns therefore form a basis of Q. Full tightness at y separately
makes all four B and C columns bases of N_y.

Every i in I_y has C_i(x)=0, because C_i is in N_y and x lies in W_y.
Thus P_i=0, and both its B_i and C_i belong to K_y. The two selected B
columns and the two other C columns on I_y are independent and each is
a basis of K_y. In particular P is supported entirely on I_z.

## The original x frame fixes the complementary middle plane

For every i in I_y, its old B_I column is essential because P_i=0.
Choose the physical d_i with B_j(d_i)=delta_(ij) for all old j in I.
The unchanged source-x identity gives C_i=M_x(d_i,-). Consequently

`omega_x(B_j,C_i)=delta_(ij)` for every old j in I, i in I_y.

For j in I_z this pairing is zero. Since C_Iy is a basis of K_y, all
B_Iz belong to its orthogonal complement K_z. They span K_z: the old
B_I span is all N_x, and the two I_y columns account for exactly K_y.
The three-column B_Iz map therefore has rank two and unique relation P,
with p=|P| between one and three in the relaxed complete circuit cover.
Actual nonzero-factor restrictions may shorten this cover, but are not
needed here. The p P-active columns span exactly p-1 dimensions.

The original C_I span has dimension five and equals N_x+<c>: its actual
source-x output contains N_x, and C_I(x)=P is nonzero. Hence the three
original C_Iz are independent. Also Q has zero intersection with this
five-space. Indeed Q is disjoint from N_x and annihilates x, whereas
the c direction has c(x)=1.

At first z the five active slots are exactly I_z union G_on. Their full
C columns have rank five (three C_Iz plus the independent Q basis).
The actual matrix rank is four. Sylvester and containment of its actual
image therefore force their full B span to have rank four and equal
N_z. In particular the two B_Gon also lie in N_z, and tightness at y
puts them in N_y; they form a basis of Q.

## Derive the exact thirteen-live orientation at z

The new source-A support is the SAME five slots I'=I_z union G_on.
Their selected old B span equals N_z, so all five annihilate W_z. The
completed actual SEM full-decomposition radical-live floor thirteen
from [SEM12 exclusion](../semisimple_minimal12_exclusion18/README.md)
applies to the original B family at the actual SEM point z. There are
already five zero slots on W_z, so the B family is exactly thirteen-live,
and every other original slot is W_z-live.

This derives the precise thirteen-live form; it is not assumed from the
old selected liveness at W_x. The actual intrinsic SEM restriction rank
is not claimed to be thirteen. The full selected five-column kernel is
the same old P on I_z, extended by zero on G_on. The five full C columns
have rank five, so the available zero-radical orientation uniquely
selects old B, with old C as other.

The near-five normal-form interface for this exact original source and
zero set preserves all factors. Its new mu is

`mu'=c(z)`.

Indeed on I_z the other point word is P*c(z), by the old restriction
on W_x, and on G_on it is zero because Q annihilates E. This is the
actual nonzero kernel word times c(z). A mu-zero common restriction may
still be nonzero away from z; that case is retained below.

## Both new mu cases give the same inside bound

Put

`h=#{old h in H:C_h(y)=1}`,

`d=C_g0(y)=C_g0(z)`, a bit.

Each old H has C_h(z)=1+C_h(y), since C_h(x)=1. The two C_Iy columns lie
in K_y and kill z. The G_on columns lie in Q and kill E. Thus the new
selected-live OTHER-active inside set H' has exact size

`|H'|=10-h+d`.

The total other point weight at z is p*mu'+|H'|. This distinction is
essential: the term10-h+d is not total C(z) in the mu-one case.

If mu'=1, the completed [whole-H9 precise mu-one frontier](../semisimple_near5_thirteen_mu1_H9_complete_obstruction18/README.md)
applies to this newly derived thirteen-live orientation and gives
|H'|>=10. Therefore h<=d. Also c(y)=c(x)+c(z)=0. All old I and G_on
third evaluations at y are zero. Hence total C(y)=h+d<=2, contradicting
the actual source-C matrix rank four at y.

If mu'=0, use the completed precise zero-mu other-point lower ten. Its
exact interface is the fixed original source/selected/other near-five
form, combining the old small-support and
[point-eight exclusion](../semisimple_near5_thirteen_zero_mu_point8_obstruction18/README.md)
with the completed [point-nine exclusion](../semisimple_near5_thirteen_zero_mu_point9_obstruction18/README.md).
The point-nine large-support bridge is part of that completed input,
not a new assumption that the first active rank is one. Its exact
completed primary/separate/root anchors must be authenticated before
this argument is counted. Here total C(z)=|H'|, so it gives |H'|>=10,
again h<=d.

Now c(y)=1, and the exact original third-point support at y consists of
the p P-active old I_z slots, h old H slots, and possibly g0. Thus

`C(y)=p+h+d<=p+2`.

The full selected B columns of those p old I_z slots span p-1 dimensions
in K_z, disjoint from N_y. The actual source-C=y matrix has full B image
N_y of dimension four. Its complete active original B span contains
both N_y and those p-1 directions, so its dimension is at least p+3.
There are only C(y) active slots, which yields

`C(y)>=p+3>p+2`.

This is a full original-column image deficit. It includes p=1 and
repeated P-active selected columns; no independent-column premise is
added. Both mu possibilities are therefore impossible.

## Required finite interfaces and remaining scope

Before clean acceptance, reconstruct the three Cartan E planes and both
y/z activity label choices at canonical x, their full K_y/K_z/Q radical
images, direct sums, inverse-form orthogonality and actual small image Q.
Retain every original circuit P supported on the three I_z slots, all
essential I_y dual readouts, all full c lifts and every g0 restriction.
Check the exact binary h/d/mu count identities and the p-1 column-rank
identity in original slots. No factor is replaced by an arbitrary
coordinate frame in the claimed theorem.

Authenticate the completed SEM live-thirteen, whole-H9 mu-one and exact
zero-mu other-ten inputs in the newly derived roles, including their
full transitive provenance and separate/final-root gates. A conditional
zero-mu profile or an uncompleted point-nine reproof cannot replace the
completed point-nine theorem. All28 actual source normalizations and
full input/inverse/covector transports must preserve the original
outside set and the derived new five-slot support.

The three-active-G Cartan case remains outside this proof. The six
noncommuting J2 domains have their separate necessary four-lambda form.
The three commuting FLAG/regular J2 planes and all36 J3 planes use
different completed or pending leaves. This candidate alone proves no
whole H10, selected-own point floor or global rank result.
