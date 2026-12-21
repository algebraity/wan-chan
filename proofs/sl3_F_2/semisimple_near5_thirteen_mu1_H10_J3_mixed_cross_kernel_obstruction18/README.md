# The mixed J3 cross block cannot have the original ten-column H factorization

This full mathematical specification precedes clean code. The directory
was checked absent before creation. The candidate theorem concerns the
27 actual mixed J3 planes at a semisimple binary source point: their two
non-source points have contraction ranks four and six. The argument uses
the same original ten H columns throughout. It does not require the low
point to have source weight four or five, or a new point-weight bound at
the common radical point.

The parent owns the executable models and future clean calibration. The
algebraic original-factor reduction and support/quotient-kernel compression
were developed in this analytic work, with the parent supplying the model
covers, physical orbit computation and complete-kernel experiments. This
specification is not an independent finite audit of those experiments.
Exploratory files are not mathematical or executable dependencies of the
future clean theorem. No finite, Lean, production, global-rank or
extension-field acceptance is asserted by this proof-only document.

## The local theorem and the exact application

Work over F2 with V=sl3(F2), the nondegenerate trace pairing, and

`tau(a,b,c)=tr(a[b,c])`.

For a physical point t put W_t=ker(ad_t) and N_t=Ann(W_t). Fix a
semisimple rank-four point x. At each of the 27 physical mixed J3 planes
choose its unique rank-four non-source point y; put z=x+y, which has rank
six. Then W_x and W_y have dimension four. Define the actual first-slice
matrix space

`L=L(x,y)={tau(a,-,-)|_(W_x x W_y): a in V}`.

The literal geometric calibration must prove dim(L)=6. The local theorem
to be calibrated is that the actual tensor on V x W_x x W_y has no
factorization by ten original columns A_h,b_h,c_h such that

1. the full A_h span has rank six;
2. every b_h in W_x* is nonzero, and the ten-column b map has rank four;
3. `sum_h A_h tensor b_h=0`;
4. `tau|_(V x W_x x W_y)=sum_h A_h tensor b_h tensor c_h`.

The c_h in W_y* are arbitrary, including zero and equal columns. No
additional point-value assumption on them is needed for the local
theorem. The full original A_h are not sampled independently from the
actual tensor in this model.

Here is its precise original-factor H10 application. At the original
semisimple source x, let I be the five source-A-active slots, H the ten
original selected-live slots with C_h(x)=1, and G the other three slots,
with C_g(x)=0. The precise normal form gives

`B_i|W_x=0 (i in I)`,

`A_h(x)=A_g(x)=0`,

and all original B_h|W_x are nonzero. Assume the established H10 necessary
ranks in this application, namely full A_H rank six and B_H|W_x rank
four. The local theorem may instead take these ranks explicitly as
hypotheses, so it does not depend on a count-specific H9 exclusion.

Let S=span(full A_H), E=Ann(S). Suppose E is one of the 27 mixed J3
planes above, with

`Q=span{tau(y,w,-):w in W_x}`, dim(Q)=3.

On y x W_x x V, the original I vanish in the middle and H vanish in the
first slot. Only the three original G terms remain. Therefore all three
A_g(y) are one, the three B_g|W_x have rank three, and the three full C_g
form a basis of Q. Alternation gives Q subset N_y: for t in W_y,
tau(y,w,t)=0. Consequently all original G third factors kill W_y.

On V x W_x x W_y the same I and G therefore vanish, leaving exactly H.
At the original third input x, the I terms vanish on middle W_x and the
G terms have C_g(x)=0. The actual tensor there vanishes because x
centralizes W_x. Since every C_h(x)=1, this gives the same-column identity

`sum_(h in H) A_h tensor(B_h|W_x)=0`.

Thus the four local hypotheses apply. They do not use the original I
kernel word P, a resampling of G, an A(y)=4/5 split, a source-five
reorientation, FLAG-five exclusion, whole-H9, MAX9 or a common-radical
B/C lower bound. All nonempty original P words remain supported by the
application because no step selects or changes them.

For completeness, rank(B_H|W_x)=4 also follows directly when only the
rank-six first hypothesis is supplied in this H10 application. A nonzero
w in W_x killing every B_h would kill the original I as well, leaving at
most three G terms to supply the actual matrix tau(V,w,V). Every
nonzero physical w has actual matrix rank at least four. This is an
actual point-floor fact, separate from a selected-own activity bound.

## The same ten-slot kernel, with no independent change of factors

Let A:F2^10 -> S send the h-th coordinate to the original full A_h, and
B:F2^10 -> W_x* send it to b_h=B_h|W_x. Use the standard coordinate dot
product on the original ten-slot space. The zero product A B^t=0 and
the ranks six and four give

`K=row(B)=ker(A)`, dim(K)=4,

`D=ker(B)=K^perp=row(A)`, dim(D)=6.

Here row(A) is the evaluation image of the physical first inputs under
`a maps to (A_h(a))_h`. These equalities are about identical original
slots, not about abstract unrelated rank-six and rank-four spaces.

For the ten original restrictions c_h=C_h|W_y define

`Psi_c(q)=sum_h q_h b_h tensor c_h`.

The actual first-slice map is Psi_c composed with the original A
evaluation map, whose image is D. Hence

`Psi_c(D)=L`, and `Psi_c|D` is an isomorphism.

Any positive certificate proving rank(Psi_c|D)<=5 contradicts this
necessity. No coefficient outside this cross block is needed.

This enlargement retains every original restriction c_h and all its
invisible full lifts. Indeed x is outside W_y in a mixed J3 plane, so
any restriction c_h on W_y extends to a full original C_h with C_h(x)=1.
The original middle lifts invisible on W_x are unrestricted here. The
model does not independently alter the original A family: if an allowed
Psi_c|D were an isomorphism, its inverse composed with the actual slice
map would fix the first evaluation map. This observation concerns only
this cross block and is not a completion of the full tensor.

## Repeated original middle columns and a pure support deficit

For each nonzero b in W_x* define its actual rank-one fiber

`F_b={c in W_y*:b tensor c belongs to L}`.

It is a linear space. If one equal-b group has m original slots, its
even-sum coordinate subspace U_b has dimension m-1 and is contained in
D. On it Psi_c(q)=b tensor(sum_h q_h c_h), which lies in b tensor F_b.
Injectivity of Psi_c on D therefore forces

`m-1<=dim(F_b)`.

This proof includes c_h=0 and repetitions among the c_h. It forbids them
only when injectivity and the actual fiber make them impossible.

There is also a useful parameter-free support bound. Let s be the number
of distinct nonzero b_h, and let R(L) be the span of all rank-one matrices
in the actual L, with dimension r. The direct sum U of the even-sum
subspaces over all equal-b groups has dimension 10-s. Each generating
group maps into rank-one matrices in L, so

`Psi_c(U) subset R(L)`.

As dim(D)=6, this yields

`rank(Psi_c|D)<=r+dim(D/U)=r+s-4`.

Surjectivity onto L6 thus requires s>=10-r. In particular an actual L
with no rank-one point requires ten distinct b_h. If r=3, a list with
at most six distinct b_h is impossible without solving for any c_h.
The bound alone does not settle support-seven or support-eight lists.

The finite actual rank-one census has two shapes. Nine mixed contexts
have no rank-one point. Eighteen have exactly five, spanning a
three-space R. They are the union of

`b0 tensor (C2 minus {0})` and `(B2 minus {0}) tensor c0`,

where B2 and C2 are two-dimensional and contain b0 and c0. The two
three-point sets intersect at b0 tensor c0. Their middle-fiber dimensions
are two, one and one in the three nonzero B2 directions; all other twelve
middle directions have fiber zero. Consequently the multiplicity caps
are three, two, two, and one in the other twelve directions.

The five-point assertion must be proved by a complete literal census
of the 64 matrices of each actual L, not inferred from its dimension.
Likewise, no theorem that an arbitrary rank-one-free six-space is
obstructed is asserted here; spaces unrelated to this Lie cross block
cannot be substituted for the actual L.

## A complete finite model with the original third restrictions

Fix a nonzero middle-column list b=(b_1,...,b_10) of rank four and choose
a basis q_1,...,q_6 of D=ker(B). Choose any fixed linear quotient map
pi:Mat(4,4) -> Mat(4,4)/L. All forty bits of the original c_h restrictions
are independent variables. The necessary inclusion Psi_c(D) subset L is
exactly the homogeneous linear system

`M_b c=0`, with components `pi(Psi_c(q_i))`.

A redundant packing may use sixteen coordinates of the quotient
remainder for each q_i, giving 96 scalar equations in the same forty
variables. No column is deleted because its visible b is repeated, and
no zero c is excluded. A complete kernel of this system contains all
possible original c restrictions. The constant c_h=c0 gauge belongs to
it and has zero induced map on D, but deleting only this guessed gauge
does not by itself give a complete image-map parameterization.

Every clean model must carry one of the following positive certificates.
These certificates work for every solution of M_b c=0, so no full
enumeration of its parameter words is a premise.

### A fixed nonzero first kernel

Provide a nonzero original ten-slot word q with Bq=0. Choose six matrix
coordinate functionals whose restriction to L is an isomorphism onto
F2^6, with a directly checked nonsingular minor. For each coordinate,
provide a row-combination mask showing that the corresponding linear
form in Psi_c(q) lies in row(M_b).

The six forms vanish for every allowed c. Since Psi_c(q) is already in
L, it is zero. Thus Psi_c|D is not injective. Each row identity is checked
against all forty original c columns, not just against a numerical
sample or a selected kernel basis.

### A fixed proper collective output

Provide a matrix functional f annihilating every Psi_c(q_i) for every
allowed c, and an actual l in L with f(l)=1. For each of the six q_i,
give a positive row identity expressing f(Psi_c(q_i)) in row(M_b).

It follows that all allowed images lie in the proper hyperplane
L intersect ker(f), so their rank is at most five. An equivalent complete
kernel-based producer may build the collective image, but the final
certificate must directly establish these six row identities and the
positive pairing with the actual L.

### A fixed four-space mapped into the rank-one span

In a five-rank-one-point context let R=R(L), dim(R)=3. Provide four
independent original words d_1,...,d_4 in D. Choose three matrix
functionals eta_1,eta_2,eta_3 that kill R and give an isomorphism
L/R -> F2^3. Verify this quotient restriction by literal ranks.
For every pair (d_i,eta_j), give a row-combination identity showing

`eta_j(Psi_c(d_i)) in row(M_b)`.

Then every allowed c maps the same four-space D4=span(d_i) into R.
The domain quotient D/D4 has dimension two, so

`rank(Psi_c|D)<=dim(R)+dim(D/D4)=3+2=5`.

This is a common quotient-domain kernel, not a claim that there is a
fixed first kernel before quotienting by R. It covers support-seven and
support-eight cases too. Twelve positive row identities suffice. No
odd alternating normal form, parameter-by-parameter singularity test,
pointwise minor search, or assumed determinant identity is needed.

The pure support-deficit proof is a special case when the repeat-even
space already has dimension at least four. It may be used as an early
prune, but cannot replace the four-space certificate in the larger
support cases. All certificates and their ranks are checked in the
original slot coordinates after any computational basis changes.

## Complete middle-column enumeration and actual physical orbits

Permuting the original ten H slots simultaneously in A,b,c changes no
hypothesis. It is therefore complete to enumerate unordered multisets of
the fifteen nonzero physical forms on W_x, retaining every multiplicity
allowed by the proved fiber caps.

For a rank-one-free actual L this gives exactly C(15,10)=3003 distinct
ten-subsets. For the five-point actual L the cap generating polynomial is

`(1+t)^12 (1+t+t^2)^2 (1+t+t^2+t^3)`.

Its t^10 coefficient is 23881. Rank-deficient b lists are discarded only
after a positive literal rank check against the rank-four original
middle-map hypothesis. All remaining rank-four lists require one of the
positive certificates above. In particular repetitions are never
discarded by pretending that the original ten products were a basis.

The canonical source can be x=64 in the literal trace-zero matrix
coordinates, with W_x basis [1,4,64,128]. Clean geometry must rebuild the
127 two-planes through x and the 27 mixed J3 choices, including full
physical radicals and the actual full eight first slices for L.

There is a legitimate reduction to four physical orbits. The six actual
GL3 conjugations fixing x, together with optional full matrix transpose,
give twelve actual tensor automorphisms. Their orbit sizes on the 27
mixed contexts, classified by the actual types of y and the unique
nonzero common-radical point k, are

| type of y | type of k | orbit size | canonical representative y |
| --- | --- | ---: | ---: |
| SEM | SEM | 12 | 130 |
| SEM | FLAG | 3 | 99 |
| FLAG | SEM | 6 | 210 |
| FLAG | FLAG | 6 | 33 |

The first and fourth orbits have five rank-one points; the second and
third have none. The rank-one model covers thus need two sets of 3003
lists and two sets of 23881 capped multisets, if the clean physical
orbit transport is fully authenticated. An unreduced all-27 computation
is an optional cross-check, not a replacement for authenticating the
orbit maps used in the proof.

Transpose is a simultaneous actual input transformation, not a swap of
arbitrary restricted coordinates. In characteristic two,

`tr(a^t [b^t,c^t])=tr(a[b,c])`.

This follows by reversing the product inside the trace and using cyclic
trace invariance and the characteristic-two commutator signs. Every
conjugation and transpose map preserves trace-zero matrices, the trace
pairing, radicals, actual full tensor coefficients, and the relevant
full original covector transports. The restricted L maps consequently
factor through actual invertible maps on W_x and W_y; they preserve
rank-one fibers, all b multiplicities and every certificate rank.

An arbitrary GL4 change of restricted physical coordinates is not
identified with an actual conjugation. Computational choices of bases
are allowed only with an explicit invertible coordinate transport of
the same actual L and original columns.

## Clean proof and calibration obligations

The clean package must reconstruct its inputs from pinned literal
matrix arithmetic and the actual trace tensor. It must not import
exploratory model outputs or an earlier negative verifier. Its receipt
must separately authenticate the following complete obligations.

1. Rebuild all physical radicals and mixed-plane roles at canonical x;
   verify all actual first slices, dim(L)=6, the rank-one census and
   fiber caps for every orbit representative and all transported roles.
2. Authenticate the six x-fixing conjugations, transpose, their complete
   input maps, inverses and full covector duals. Check actual coefficients
   and dual pairings. Bind each of the 27 physical y to its representative.
3. Enumerate both 3003 and both 23881 model domains exactly, including
   repeats and zero third restrictions. Rebuild the full forty-variable
   inclusion matrix for every rank-four b list, and check its stated
   complete kernel or equivalent exact row-rank data.
4. Check every positive first-kernel, proper-output or four-space/R3
   certificate against the actual forty-column equations, including all
   nonsingularity and positive actual pairings. A digest or census alone
   is not a certificate. Counts of the certificate types are outputs of
   the forthcoming clean computation, not assumptions of this proof.
5. Retain the exact original I/H/G role implications above, arbitrary
   original circuit P and all invisible first/middle/third lifts.
   Authenticate all 28 semisimple source normalizations, the 28x27=756
   physical mixed-point bindings, and all six family-role permutations.
   Check actual full input/inverse/covector transports; do not select
   new original supports during transport.
6. Publish the complete payload and primary JSON roundtrip, unchanged
   ordinary replay, a separate implementation and full mathematical
   review, and the final restored root receipt before acceptance.

The binary square-to-linear diagonal argument from the earlier A(y)=5
leaf is not a premise here. Nor are that leaf, the common-k point bounds,
FLAG-five or whole-H9 negatives executable inputs. The current theorem
is about these actual binary cross spaces with the explicit same-H
factorization hypotheses. Its finite proof may not be extended to an
algebraic closure merely by retaining the same wording.

The nine other J3 planes, whose two non-source points both have rank six,
are outside this mixed theorem. They admit a separate simple source
activity argument: if the same three G alone supply the J3 image, all
their first values are one at both points, so the total original A
activity across the two points is 5+6=11, below the actual matrix floors
6+6=12. That observation can be composed in a distinct full-J3 wrapper
after its exact interfaces are checked. The J2 planes and whole H10
remain separate. No conclusion about the global rank interval is drawn.
