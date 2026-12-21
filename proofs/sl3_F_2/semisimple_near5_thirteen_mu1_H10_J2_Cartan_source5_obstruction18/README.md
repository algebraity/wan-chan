# A three-active-G Cartan J2 plane cannot have source weights five and six

This complete proposed proof precedes code. Its directory was checked
absent before creation. It treats the three Cartan J2 planes in the
precise original I5/H10/G3 mu-one form, with all three original G first
factors active on the plane and one non-source point of source weight
five. The other point then has source weight six. Independent review,
exact completed input bindings and all clean finite gates remain pending.
No exclusion is accepted merely by writing this specification.

The parent developed this argument from the original-frame Cartan
analysis. It uses the completed analytic SEM full-decomposition live13,
whole-H9 mu-one and precise zero-mu other-point lower-ten inputs. Their
actual Lean assemblies and production status remain separate. The new
local ingredient is a physical rank-one chart obstruction, not a search
over decompositions or a universal classification of matrix spaces.

## Same original factors and exact older interfaces

Use V=sl3(F2), tau(a,b,c)=tr(a[b,c]), M_t=tau(t,-,-),
W_t=ker(M_t), and N_t=Ann(W_t) in full covector coordinates.
At the original semisimple source x keep the same original I5/H10/G3,
with source A, selected B and other C. Every A_I(x)=1, every A_H(x)
and A_G(x) is zero. The full B_I span is N_x of rank four, with sole
nonzero kernel word P. For a full original c with c(x)=1,

`C_i|W_x=P_i(c|W_x)`.

All original C_H(x)=1, C_G(x)=0, and every B_H|W_x is nonzero. Assume
the H10 necessary ranks full A_H rank six and B_H|W_x rank four.
Every A_H kills the same physical E=Ann(span full A_H).

Let E have three semisimple rank-four points x,y,z=x+y, all commuting.
Assume A_G(y)=1 for all three original G slots, and A(y)=5. Exactly
two old I slots are active at y; call them I_y. The other three are I_z.
Binary linearity gives A(z)=6. Set Q=span(tau(y,W_x,-)), a two-space.
The actual Cartan identities are

`N_x=K_y direct-sum K_z`,

`N_y=K_y direct-sum Q`, `N_z=K_z direct-sum Q`,

where K_y=N_x intersect N_y, K_z=N_x intersect N_z, and
Q=N_y intersect N_z. All these root-pair spaces have dimension two.
The full G other-factor span U=span(C_G) contains Q, because only the
same G terms supply y times W_x times V. It has dimension two or three.

The older inputs needed below have precisely these scopes:

1. In an ordinary actual decomposition with at most eighteen terms,
   every selected family is at least thirteen-live on every SEM radical.
   This is the completed analytic
   [full-decomposition SEM live13 theorem](../semisimple_minimal12_exclusion18/README.md),
   not an intrinsic SEM restriction rank of thirteen.
2. For a precise SEM source-five, selected-thirteen-live, mu-one
   orientation, its selected-live other-active inside set has at least
   ten slots, by the completed
   [whole-H9 frontier](../semisimple_near5_thirteen_mu1_H9_complete_obstruction18/README.md).
3. In the corresponding precise mu-zero orientation, the total other
   point weight is at least ten, from the completed small-support,
   [point-eight](../semisimple_near5_thirteen_zero_mu_point8_obstruction18/README.md)
   and [point-nine](../semisimple_near5_thirteen_zero_mu_point9_obstruction18/README.md)
   exclusions. No rank-one first-active hypothesis replaces the
   completed point-nine large-support interface.

Every use below derives its selected zero set before applying these
inputs. The first family remains the same original A; selected and
other may be the original B,C in either order, with their full original
columns retained. No new pointwise lower bound for the selected own
weight is inferred.

The original full C_I span is N_x+<c>, of dimension five: each C_i is
in that five-space, the actual M_x image contains N_x, and the nonzero
word C_I(x)=P supplies a vector outside N_x. Hence the five original
C_I are independent, including their I_y and I_z subfamilies.

## Split by the exact full other span at y

The five source-y-active terms are exactly I_y union G. Their full
other span

`C_out=span(C_Iy,C_G)`

has rank four or five. The actual source-y matrix has rank four, and
there are five columns, so these exhaust the possibilities. The two
routes below preserve this same five-slot support.

## Rank-four C_out forces an impossible binary middle chart

If rank(C_out)=4, actual image containment gives C_out=N_y. Thus all
five original C columns on I_y union G kill W_y. SEM live13 makes
the original C family exactly thirteen-live there, with precisely
those five selected-zero slots. Use the same source A at y, selected
old C and other old B in its precise near-five orientation.

The inside slots are I_z union H. All original B_Iz lie in N_x and
kill y, because y belongs to W_x. Therefore the new other-active inside
set consists solely of old H with B_h(y)=1. In its mu-one case the
whole-H9 input gives at least ten such slots. In its mu-zero case the
outside other point word is zero, so the other-point lower ten gives
the same inside bound. There are only ten old H. Hence

`B_h(y)=1 for every original h in H`.

Also U=span(C_G) is either Q or Q plus one line in K_y, since U is a
two- or three-space contained in N_y and contains Q. Put R=Ann(U).
It contains x. The original I vanish on middle W_x and G vanish on
third R. Therefore exactly H supplies the actual V times W_x times R
cross block. At third x, C_H(x)=1 gives the same zero product

`A_H (B_H|W_x)^transpose = 0`.

Write b_h=B_h|W_x. The full first rank six and middle rank four give
D=ker(B_H|W_x)=row(A_H), of dimension six. The map

`Psi(q)=sum_h q_h b_h tensor(C_h|R)`

must send D onto the actual cross first-image L. The physical lemma
below gives dim(L)=6, so this map is injective on D.

If b_h=b_k for two old H slots, their nonzero original difference word
e_h+e_k belongs to D. Its Psi image is

`b_h tensor((C_h+C_k)|R)`.

If this is zero, injectivity already fails. Otherwise it is a rank-one
matrix in L whose middle factor takes value one at y. The physical
lemma forbids that. Thus all ten b_h must be distinct. A four-dimensional
binary covector space has exactly eight forms with b(y)=1. Ten such
distinct forms do not exist. This contradiction excludes rank-four
C_out, including zero/equal original C_G columns in the rank-two case.

### The actual rank-one chart lemma

Simultaneously diagonalize the commuting idempotents by an actual GL3
conjugation:

`x=diag(1,1,0)`, `y=diag(0,1,1)`, `z=diag(1,0,1)`.

Let D_0 be the diagonal trace-zero two-space, Q=U_12,
K_y=U_13, K_z=U_23, where U_ab=span(E_ab,E_ba). Then
W_x=D_0 direct-sum Q and N_y=K_y direct-sum Q. If U is Q or
Q plus a line in K_y, its annihilator R contains D_0 and all K_z.
The restrictions to R of K_y and K_z covectors have disjoint supports;
restriction is injective on K_z.

Decompose a first input a into diagonal, a_12, a_13 and a_23 parts.
For its cross matrix T_a=tau(a,-,-)|W_x times R, its middle x and y
rows are

`T_a(x,-)=(a_13+a_23)|R`, `T_a(y,-)=a_13|R`,

under the trace identification. The a_12 part in the second equality
vanishes on R because U contains Q. Suppose T_a=b tensor f is a
nonzero rank-one matrix with b(y)=1. Then f=a_13|R is nonzero. The x
row and disjoint root supports force a_23=0 and b(x)=1. For a middle
input w in Q, the K_z component of [a,w] comes only from [a_13,w].
Every nonzero a_13 has a nonzero such bracket for some w in Q. Since
K_z is fully retained in R, that row is nonzero on K_z. But every
multiple of f=a_13|R vanishes on K_z. This contradicts rank one.

The same rows establish the full first kernel. If T_a=0, the x/y
rows first give a_23=0. The Q-middle rows evaluated on K_z force
a_13=0, even when part of K_y was removed by U. Those rows evaluated
on D_0 then force a_12=0. Conversely every diagonal a gives zero:
its Q-middle output is in Q, which annihilates R. The first kernel
is exactly D_0=E, so dim(L)=8-2=6.

This is a physical block proof. A clean finite check must also rebuild
the six ordered canonical Cartan pairs and, for each, the four U
choices Q or Q plus a K_y line. The dimension and empty rank-one
middle chart then have 24 literal contexts. No arbitrary GL4 is a
tensor symmetry and no unrelated rank-one-free space is substituted.

## Rank-five C_out: the new selected family is old B

Now let rank(C_out)=5. Sylvester's matrix-rank inequality and actual
image containment force the full B span of the five y-active terms
to have rank four and equal N_y. Thus the original B family is exactly
thirteen-live on W_y, by SEM live13, with selected-zero set I_y union G.
Its other family is old C. Necessarily C_G has rank three, as otherwise
two C_Iy and the rank-two G span could not have full rank five.

Let P' be the sole nonzero kernel word of this new five-column B map.
The near-five point word at y is C_out(y)=mu' P'. The x point word
is (P_Iy,0_G), since all original C_G(x)=0. Because x commutes with
y, M_y(-,x)=0; this x word is also in the same B kernel.

### If P_Iy is nonzero

Then (P_Iy,0_G)=P'. The old B_I kernel is the line spanned by P,
so the relation on old I_y forces P_Iz=0. In particular p=|P|<=2.
The y point word now gives C_G(y)=0 and mu'=c(y). Old I_z also has
C_Iz(y)=0. The new inside other-active set is therefore exactly old
H with C_h(y)=1. In either mu case, the same H9/zero-mu inputs used
above make all ten old H active there.

Consequently all C_H(z)=0, all C_G(z)=0, and C_Iz(z)=0. Only the
at-most-two old P-active I_y slots can contribute at z. Thus C(z)<=2,
contradicting the actual contraction rank four. This excludes every
rank-five C_out with nonzero old P_Iy.

### If P_Iy=0 and mu'=0

Now P is supported on the three old I_z slots, so p<=3. The y word
vanishes on the new outside five, in particular C_G(y)=0. Together
with C_G(x)=0, this gives C_G(z)=0. Binary linearity on the old I
and H, with their unchanged x evaluations, gives the exact integer sum

`C(y)+C(z)=p+10<=13`.

The new precise zero-mu other-point lower-ten input gives C(y)>=10.
The actual point rank gives C(z)>=4. Their sum is at least fourteen,
contradicting the displayed bound.

### If P_Iy=0 and mu'=1

Every C_Iy(y)=0 because y belongs to W_x. Hence P' is supported only
on G, and the full B_G map has rank two: it has that nonzero relation,
while its actual Q image requires rank at least two. The independent
three-column C_G span contains Q and has nonzero evaluation at y.
Its y-kernel is precisely Q. Since every N_x covector kills y and
Q intersects N_x trivially,

`span(C_G) intersect N_x = {0}`.

The three old C_Iz are independent and lie in N_x+<c>, with c(x)=1.
Every C_G kills x. Any vector in both spans would therefore lie in
N_x, and hence be zero. At first z the six active columns, exactly
I_z union G, consequently have full C rank six.

The actual source-z matrix has rank four. Sylvester's inequality on
these same six terms forces their B span to have rank four and equal
N_z. All six original B columns therefore kill W_z. The original B
family has at most twelve live terms there, contradicting SEM live13.
This excludes the final rank-five alternative.

## Required checks and remaining scope

All cases use the same original factors and exact original source
supports. No H column, I circuit or G basis is independently sampled.
The full rank-four versus rank-five C_out split is exhaustive. The
mu-one inside bound is distinguished from a total other point weight;
the mu-zero outside point word is zero exactly where that distinction
is used. All original zero/equal relaxed columns remain until a full
rank or essential-column argument excludes them.

A future clean calibration must pin the completed analytic SEM13,
whole-H9 and zero-mu lower-ten interfaces with full transitive
provenance and prior separate/root gates. It must reconstruct all
three Cartan planes, both y/z source-label choices, all 24 physical
rank-one-chart contexts, the exact first kernels, and every original
activity/kernel/count implication in the cases above. The 28 source
maps, their inverses and full covector duals must transport the same
original factors. No negative verifier is to be imported or executed
to replace a missing completed interface.

After mathematical, primary, unchanged ordinary, independent and
final root gates, this would exclude only three-active-G Cartan J2
with non-source source weights five and six. The tight-four/seven
Cartan alternative and the two-active-G case remain separate. The six
noncommuting mixed J2 planes also remain separate. No whole H10,
stronger global bound, actual Lean admission or algebraic-closure
tensor-rank result is claimed here. The certified interval stays18–19.
