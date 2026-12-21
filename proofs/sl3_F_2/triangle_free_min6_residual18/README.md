# The triangle-free minimum-six escape has only two residual code types

Let C be an injective full-support binary[18,8,>=6] code. A six-triple
means three distinct weight-six words u,v,u+v. This package proves:

* If C has no six-triple, it has at most24 weight-six words.
* An even C has at least36 weight-six words and therefore a six-triple.
* Any repeated generator column forces at least27 weight-six words and
  therefore a six-triple.
* If C has no six-triple, puncturing outside any weight-six word gives
  one of exactly two residual[12,7,4] types. The two types are explicit
  kernels of affine12-point parity-check sets in F2^5.

For a factor family of a full actual eighteen-term sl3(F2) decomposition
with minimum six, every six-triple must contain an actual rank-four
input direction. Consequently an even family or a family with a repeated
column necessarily has a rank-four direction of weight six. If all49
rank-four directions have family weight at least seven, the family is
odd, projective, has16 through24 weight-six words, and has one of the two
residual types below. The lift classification is not yet complete;
no catalogue-completeness premise or rank19 claim is made.

## A triangle-free constant-weight family has at most24 members

Let S be the set of weight-six codewords. If u,v in S are distinct,
minimum distance six gives |supp(u) intersect supp(v)|<=3. Equality
would make u+v another weight-six word. Without six-triples the
intersection is at most two, so any two S words have distance at least
 eight.

If |S|>=25, the total number of ones in S is at least150. Since there
are18 coordinates, some coordinate occurs in at least nine S words.
Choose nine such words and puncture that coordinate. They are nine
length17 words of weight five and pairwise distance at least eight.
Let z_j,0<=z_j<=9, be the nine-word one-count in punctured coordinate j.
Then sum_j z_j=45. For every integer z the consecutive-root inequality
(z-2)(z-3)>=0 gives z^2>=5z-6. Thus

    sum_j z_j^2 >= 5*45 - 6*17 = 123.

The sum of all36 pairwise distances is

    sum_j z_j(9-z_j) = 9*45 - sum_j z_j^2 <= 282.

But every distance is at least eight, making this sum at least288.
Contradiction. This proof is entirely integral and does not require a
real rank inequality or a constant-weight-code table.

## Exact code-moment bounds forcing a six-triple

The full-support dimension-eight character argument in
[low_weight_directions18](../low_weight_directions18/README.md) gives
A6>=16. If p counts equal-column unordered pairs, its exact second
moment is sum_x K2(w(x))=256p. Retaining that term in the existing P6
certificate gives

    A6 >= (46+34p)/3.

If p>=1 this forces A6>=27>24.

For an even code use the new polynomial

    P(i)=-(i-8)(i-10)(i-12)/48
        =7/32 + K1(i)/8 + K2(i)/32 + K3(i)/64.

For even i>=6 it satisfies P(6)=1 and P(i)<=0 at every i>=8.
Also P(0)=20. Full support gives zero first moment, and all higher
character moments are nonnegative. Therefore

    20+A6 >= sum_x P(w(x)) >= 256*7/32 = 56,

so A6>=36>24. Retaining the exact higher moments further gives
A6>=36+8B2+4B3, where Bj counts j-column zero-sum subsets, but the
weaker36 bound suffices here. No dual minimum distance is assumed.

## Physical interpretation for actual sl3(F2)

Every actual nonzero input contraction has rank four or six. If an
input six-triple consists of three rank-six directions, its plane
is exactly nine-live in that family, by the binary identity that the
sum of its three weights equals twice its live count. The complete
existing pencil certificates say that all5622 rank-six-only planes
have ordinary pencil rank ten except the eight plane65 radical
planes, whose rank is nine. The latter24 point directions already
have checked family weight at least eight. Thus a six-triple cannot
consist of three rank-six inputs in an actual length-eighteen
decomposition. At least one of its inputs has actual rank four and
family weight six.

This applies to each mode by actual tensor symmetry. These are
conditional minimum-six statements; they do not assert that minimum
six is already universal.

## Residual dimension and distance

Choose a weight-six c in C, whose existence follows from the exact
moment bound. Put its six support coordinates first. Puncture C on
those six coordinates. The projection has kernel exactly{0,c}:
any nonzero word supported on those coordinates has weight at least
six and must equal c. The residual has length12 and dimension seven.

If a residual word v has weight three, its two lifts differ by c.
Their total weight is6+2*3=12, while each lift has weight at least six.
Both are weight six, and together with c they form a six-triple.
Therefore a triangle-free C has residual minimum distance at least
four.

Choose a full-rank5-by12 parity-check matrix H of that residual. Its
columns are distinct and nonzero, and no three distinct columns sum
to zero: a zero column, duplicate pair or dependent triple would
produce a residual word of weight one, two or three. Hence its twelve
columns form a twelve-point sum-free set S in F2^5.

## Every twelve-point sum-free set in F2^5 is affine

If no linear functional ell takes value one on every element of S,
there is an odd-cardinality zero-sum subset of S. This follows by
considering the homogenized vectors(1,s): the desired linear
functional would give a graph containing their span, and failure
means that span contains(1,0).

Choose an odd zero-sum subset of smallest cardinality. It has no
proper nonempty zero-sum subset: deleting an even one would leave a
smaller odd one, and an odd one is itself smaller. Thus it is a
minimal circuit, whose cardinality is at most six in a five-dimensional
space. It cannot have size one since S excludes zero, and cannot have
size three since S is sum-free. It must have size five.

Write its elements as a,b,c,d,a+b+c+d, where a,b,c,d are independent.
Their span W has dimension four. In coordinates on W consider the
sixteen-vertex graph whose allowed edge differences are

    {1,2,4,8,15}.

An independent set has size at most five, as checked completely on
all65536 vertex subsets by the small finite certificate. Since all
five edge differences belong to S, the intersection of S with each
coset of W is independent: otherwise the two elements and their edge
difference would be a forbidden S triple. There are two cosets, so
|S|<=10, contradicting |S|=12.

Therefore such an ell exists. Choose coordinates in F2^5 in which
ell is the first coordinate. All twelve H columns become(1,v), with
v in F2^4. They omit exactly four of the sixteen v values.

## The two residual types and complete lift parameterization

Four distinct affine points have affine dimension two or three.
Under the affine group of F2^4, their missing sets are equivalent to
exactly one of

    {0,1,2,3}       (an affine plane),
    {0,1,2,4}       (four affinely independent points).

The finite table enumerates all1820 four-element missing sets and
supplies an invertible affine transport to a representative. Thus the
residual code is equivalent, by a coordinate permutation, to the kernel
of one of the two matrices with columns(1,v) for the remaining12 v.
Both matrices have rank five and both kernels have dimension seven
and minimum distance four. The proof does not assume a catalogue of
[18,8,6] codes.

For either canonical residual choose its explicit seven-row generator
G. Every original code, after coordinate relabeling, has generators

    c=(111111,000000000000),
    (L_i,G_i), i=1,...,7.

Each six-bit L_i is defined modulo adding c. Choose the unique lift
with sixth bit zero. Thus L is a7-by5 binary matrix, with35 free bits.
For each residual word of weight four its lift must have first-six
weight in{2,3,4}; for residual weights at least six the minimum-six
condition is automatic. To retain the triangle-free escape, check all
128 residual words and all weight-six pairs in the resulting code.
No lift has yet been omitted on grounds of equivalence or existence.
This gives a finite complete next-stage query, not a completed
classification of its solutions.

## Verification and scope

`verify.py` checks the integer distance bound, the exact even-code
polynomial, all65536 graph subsets, all1820 affine missing-set
transports, both residual matrices/kernels, and the actual rank-six-only
pencil table. `data.json` contains the finite witnesses and source
identities. Formal composition and any clause admission remain pending.
The original tensor rank interval remains18 through19.
