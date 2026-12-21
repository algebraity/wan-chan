# Independent review of the centralizer diagonal obstruction

The common-difference proof is sound for the stated binary 13-plus-5 ansatz.
It assumes that the 13 fixed opposite-factor pairs vanish on the flag
direction x, the five added first factors annihilate W, and both added
opposite factors evaluate to 1 at x. These are explicit ansatz restrictions;
the result is not an exclusion of unrestricted length-18 decompositions.

Let P have the five added first covectors as its columns. Evaluation at
(v,x,x) gives P times the all-ones vector equal to zero. The actual
contraction M(v,y)=τ(v,x,y) has rank four and factors through P in both
opposite modes. Thus rank P is at least four. Its columns lie in ann(W),
which has dimension four, so its rank is exactly four. The kernel of the
five-column linear map P has dimension one and is exactly the span of the
all-ones vector. This conclusion also prevents an added first factor from
being zero; no separate nonzero-factor premise is necessary.

For each coordinate y, subtracting the two contraction equations places the
vector (b_s(y)+c_s(y)) in ker(P). All five entries are therefore equal.
Selecting any one slot shows that these common entries depend linearly on
y: they are evaluations of the covector δ=b_1+c_1. Hence one common linear
δ exists, independent of s, and δ(x)=0. There is no assumption that the
common entry is constant as y varies.

Over F2, c_s(y)^2=c_s(y) gives the five-term diagonal contribution
(1+δ(y))M(v,y). The displayed equation (1) in the main proof then follows
by moving this expression to the opposite side. The four complementary
coordinates of v and seven coordinates of δ give exactly 52+7=59 unknown
bits. Each selected evaluation equation is linear in those bits, although
its dependence on the known variable y is quadratic.

The separate [independent audit](independent_audit.py) imports no code from
the primary verifier or the glue encoder. It uses the already separate
packed actual 3×3 matrix arithmetic, directly verifies the rank-four kernel
is W, and checks that all 257 certificate algorithms match their frozen
original/variant input arrays. It checks all 256 embedded restriction
coefficients for every algorithm, both 13-column pair ranks by exhaustive
spans, and the sparse contradiction using separate arrays for the 59
unknown coefficients. Each left coefficient is zero and the right sum is
one.

Its positive control is stronger than a generic synthetic contraction: it
uses five added first columns spanning ann(W), with sole dependence their
sum, and constructs opposite factors whose two contractions are exactly
the actual matrix M. It checks both contractions and the shared-δ
diagonal identity for every one of the 65,536 pairs (v,y). This control is
an identity check, not a positive decomposition of the whole trace tensor.

No exceptional zero or repeated-factor case invalidates the proof. The
restriction to binary squaring is essential. These certificates concern
the specified fixed centralizer algorithms and their five-term gluing
ansatz; they give no new ordinary rank bound. The finite Lean
specialization and semantic admission remain pending.

Reproduce from the repository root:

```
PYTHONDONTWRITEBYTECODE=1 python3 proofs/sl3_F_2/centralizer_diagonal_compatibility18/independent_audit.py
```
