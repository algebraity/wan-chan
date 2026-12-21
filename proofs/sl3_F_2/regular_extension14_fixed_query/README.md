# Fixed first-family cases for the all-rank-six regular extension

Frozen data: [input.json](input.json). Exact replay:
[verify.py](verify.py), with [verification.json](verification.json).
The emitter is `.work/analytic/regular_extension14_fixed_query.py`,
SHA256 `48f3b8103c38362c7e80aa47d731fa5702cc13c4560084d5d5896792703415a8`;
the canonical destination is `code/sl3_F_2/regular_extension14_fixed_query.py`.
The input records all eighteen CNF digests, factor-domain bases,
parameter IDs, radical bases, actual target cells and the positive
control. It pins every imported dependency.

This packet covers the previously unresolved orbit14 extension case
from [regular_plane_extension13_query](../regular_plane_extension13_query/README.md).
It is a necessary restriction query. No new rank bound or negative
result is claimed. The global certified interval remains 18–19.

Let R={27,230,253}, with basis x=27,y=230, and put v=5. Its extension
U=span(R,v) has seven nonzero points, all of actual contraction rank
six. The four inputs outside R, in order, are

`X=(5,30,227,248)=(v,v+x,v+y,v+x+y)`.

Assume the proposed plane65 live13 and class27 point8 bounds. A
length-eighteen decomposition in this case has thirteen A factors
nonzero on R, and its remaining five A factors vanish on all of U.
These five terms contribute zero to all three U contraction matrices.
Their B/C factors are still represented as five free eight-dimensional
slots: they contribute to opposite-family R weights and live counts.
The query therefore has eighteen opposite factors, and precisely
thirteen factors contributing to its 192 tensor equations.

## The eighteen first-family histograms

Write each retained restriction as a pair (c,alpha), where c in{1,2,3}
records A(x),A(y) and alpha=A(v). For fixed R-color counts
(n1,n2,n3), let k_c be the number with alpha=1 in color c. All six
possible ordered R profiles are the permutations of(3,5,5) and(4,4,5).
For each r in{0,1,2,3}, the weight at v+r is

`w_r=sum_c [k_c if dot(c,r)=0, else n_c-k_c]`.

Every retained factor is nonzero on R. Among the four affine inputs
X it is consequently active at exactly two inputs. Thus

`sum_(r=0..3) w_r = 2*13 = 26`, with every w_r>=6.

For a(3,5,5) profile the three R weights are8,8,10, all even. For
any two distinct affine inputs p,q, parity of w(p)+w(q) equals parity
of w(p+q). All four affine weights therefore have the same parity.
They cannot all be odd, since each would be at least seven and their
sum at least28. They are even and necessarily have multiset6,6,6,8.
There are exactly four choices of(k1,k2,k3), one for each location
of the weight-eight input.

For a(4,4,5) profile the R weights are8,9,9. The same parity relation
splits the four affine inputs into two even and two odd weights.
Their minimum possible total is6+6+7+7=26, so that is the exact
profile. The two weight-six inputs sum to the R input of weight
eight. There are exactly two choices of(k1,k2,k3), distinguished
by which of these two affine pairs is tight.

Hence the three ordered(3,5,5) profiles give twelve cases and the
three ordered(4,4,5) profiles give six: eighteen cases in total.
The generator enumerates and records all of them using the explicit
formula for w_r. This is a complete first-family histogram partition.

Within each fixed c block, jointly permute complete tensor terms
so that alpha=0 comes first and alpha=1 second. Within an identical
complete U restriction, sort the B/C pair lexicographically. These
permutations preserve all three contraction equations and every
family bound. The alpha bits can therefore be fixed constants in
each query; no arbitrary opposite-color normalization is used.

Equivalently each retained slot is an edge between the two inputs
of X where it is active. If both endpoints have weight six, its
multiplicity is one or two in the first profile, and two in the
second. For the(4,4,5) profile all five edges other than the edge
joining the two weight-seven vertices have multiplicity two; the
remaining edge has multiplicity three. This interpretation is a
check of the partition, not an additional hypothesis.

## Tight-radical factor parameters

For an affine input q with exactly six active A terms, write

`M_q=B_q C_q^T`, with both matrices having six columns.

Since the actual matrix has rank six, each matrix has full column
rank six. Its column space equals the image of M_q, or the image
of its transpose respectively. The actual contraction is symmetric
and its radical K_q has dimension two, so both spaces equal Ann(K_q).
Every active B and C factor must therefore annihilate K_q. This
argument includes zero or repeated ambient slots; active zero terms
would simply contradict the rank-six equality.

For each retained slot t, form the span of the radicals of its tight
active affine inputs. Its B and C factors both belong to the exact
annihilator of that span. The generator enumerates this annihilator
in the original physical coordinates, selects an independent basis,
and converts that basis to the fixed input basis

`(27,230,1,2,4,8,32,64)`.

The factors are parameterized by free binary coefficients in this
domain. Every allowed factor is represented. No nonzero or
distinctness premise is added. The twelve cases with three tight
inputs have216 raw B/C parameters in total, and the six cases with
two tight inputs have240, including the free five outside slots.

## Near-radical choices

The(4,4,5) cases also have two affine inputs of weight seven. At
either, M_q=B_q C_q^T has rank six and seven active columns. If both
column matrices had rank seven, their product would have rank seven
(one is injective and the transpose of the other is surjective).
Thus at least one has rank six. Its column image equals the actual
image of M_q or M_q^T, so that entire active factor family annihilates
K_q. The generator gives one selector for this B-or-C choice and
imposes its fourteen radical equations. This introduces no case
restriction: any actual decomposition has a valid selector choice.
The unused opposite family remains free in its tight-radical domain.

## Actual equations and coverage

The query imposes all64 coefficients of each of M_x,M_y,M_v. First
family coefficients c and alpha are constants. Gates reconstruct
the actual B/C factor coordinates from their domain parameters,
then sum the indicated rank-one matrices. It also imposes opposite
R live13 and point8 floors, and the weight-eight/weight-nine
rank-one orientation guards for all three modes from
[regular_two_slack18](../regular_two_slack18/README.md).
These bounds are stated premises, pending the corresponding Lean
composition. There is no flag weight-six premise.

An actual decomposition in the orbit14 common-kernel case can be
transported to this U, reindexed into one of the eighteen patterns,
expanded in the recorded factor domains, and extended to the
intended Boolean gate values and near selectors. The positive
cardinality counters use their intended threshold values; only
their necessary positive implications are required. Thus an
independently verified refutation of every case would exclude this
common-kernel orbit, after formal semantic coverage. It would not
establish universal plane14: the other three extension orbits have
verified SAT restriction models.

## Positive control

The actual D19 decomposition has a suitable all-rank-six extension
after pullback by actual automorphism index17 in the established
PC.autImgs order. Its R counts are(5,6,5), with alpha-one counts
(3,4,4), and its affine weights are(11,7,6,8). The same generator
with nineteen slots and sixteen retained terms verifies all192
actual tensor coefficients. Its tight domains and near choice are
the same mathematical constructions. This checks a nontrivial
actual-tensor case with both a tight and a near affine contraction.
The positive-control query has 6,707 variables and 20,068 clauses,
including 280 raw-parameter units. The eighteen rank-eighteen
queries have 4,862–5,929 variables and 13,682–17,453 clauses.
The exact replay validates all 324 slot-domain spans, eighteen
histogram cases and eighteen CNF hashes, as well as the 192 control
coefficients. This is an input audit; semantic Lean coverage remains
pending.

The finite partition and all support-count conclusions are binary.
The rank/image and annihilator arguments work over arbitrary fields,
but do not give extension-field coverage for this finite packet.
