# FLAG point-weight profile (5,8,5) is impossible

In an ordinary binary decomposition of the actual trace tensor with at
most eighteen terms, the point-weight profile `(5,8,5)` cannot occur at
a FLAG input, in any mode order. The proof first derives equality of
three two-dimensional projected covector spans, then uses actual paired
point floors and the reviewed `(5,4,5)` obstruction. It needs no solver,
global minimum-six premise or enumeration of complete tensor algorithms.
Independent analytic review and root replay passed; Lean composition is pending. The certified
ordinary interval remains 18–19.

The rank-two argument is a necessary condition on a full near-five
completion, not a classification of bare thirteen-term centralizer
algorithms. The genuine restricted rank-thirteen witness remains valid.
No algebraic-closure or global rank-nineteen claim is made.

## Full-completion blocks

The reviewed [near-five profile](../flag_near5_live_profile18/README.md)
forces exactly eighteen terms. Label the five-weight modes A,C and
the eight-weight mode B. Normalize the actual FLAG input to `x=1=E12`,
and write

`W=ker M_x=span[1,2,32,64]`, `U=span[2,32,64]`, `W=<x> directsum U`.

B has exactly thirteen W-live slots J. Its five other slots I are the
common x-active support of A and C. Their B factors form a rank-four
frame in `Ann(W)` with sum zero; their A,C restrictions to W are each
one common covector evaluating to one at x. A and C are W-live on at
least fourteen of all eighteen slots.

Let K be B's eight x-active slots and let R=J minus K, of size five.
K is contained in J. All A and C factors on J vanish at x; all B
factors on R vanish at x and have nonzero restriction to U.

As in the preceding near-five proofs, I cancels in every two-W
restriction: when B is restricted its factors are zero, and for the
AC pair their common restrictions factor out the sum of the five B
frame columns. Thus every two-W tensor is represented by K and R
alone, for every full factor lift. The U-cube tensor is zero and the
actual two-U/full-V matrix slice space is

`S=Alt3=span[10,68,160]`.

Let P,Q be the A,C restricted covector spans on K. Their ranks p,q
are positive and at most three. The full active column spans contain
the four-dimensional `Ann(W)`, so Sylvester gives p+q<=8-4=4. The
reviewed [line-block obstruction](../flag_near5_line_block18/README.md)
excludes p=1 or q=1 at middle weight at least seven. Hence p=q=2.

## The rank-two analogue forces P=Q=span(B_R)

Let H be the span of B's five R covectors on U. The AB pair space is
contained in

`P tensor U_B + U_A tensor H`.

If H is proper, take a nonzero B-input v in its annihilator. Evaluating
the required alternating matrix space at v gives the two-dimensional
covector image `v perp`, while the displayed containing space evaluates
into P. Therefore P=`v perp`. The analogous BC argument gives Q=`v perp`.
If H had dimension at most one, its annihilator would contain two
distinct nonzero inputs, forcing two different planes `v perp` to equal
P. Thus dim H is at least two. If dim H=2, its annihilator is a line and
the previous conclusion says precisely P=Q=H.

It remains to rule out dim H=3. Let D be the K AC product span, of
dimension d, and E the entire AC product span on K and R. Then D is
contained in P tensor Q, and E contains S. Choose a basis of D among
its rank-one K products. Compressing K into that basis and leaving R's
five products as individual columns represents E by 5+d columns.
The zero U-cube provides three kernel vectors; their R coordinates
are B_R's independent coordinate rows. Consequently

`dim E <= 5+d-3 = d+2`.

If P and Q are distinct planes, S intersects P tensor Q only in zero.
Indeed any nonzero alternating three-by-three matrix has rank two,
with the same row and column image. An alternating matrix in P tensor
Q would have this image in P intersect Q, a line, which is impossible.
Thus S intersects D trivially and

`dim E >= dim(S+D) = d+3`,

contradicting the preceding inequality.

If P=Q, S intersects P tensor P in the one-dimensional alternating
space on P. Hence dim(S intersect D)<=1. The same dimension bounds
force this intersection to have dimension one and E=S+D. In particular

`E is contained in S + P tensor P`.

Apply the formal polynomial map `sigma(M)=X^T M X`, whose kernel is
S. Its image on this containing space is `Sym^2(P)`. Every nonzero
rank-one generator `a tensor c` of E has formal product polynomial
`a*c` belonging to `Sym^2(P)`. Such a product has both factors in P.
To verify the algebra, put P=span(X,Y) in formal polynomial coordinates.
If both factors have a nonzero Z coefficient, their product has a
nonzero Z-squared coefficient. If only one factor does, its product
with the other nonzero factor has a nonzero Z-linear cross term. Both
cases are incompatible with a polynomial in X,Y alone. Therefore
all rank-one generators of E lie in P tensor P, which cannot contain
the full alternating space S. This is the last contradiction when H
has dimension three.

We have proved the necessary equality

`P = Q = H`, `dim H=2`.

This argument does not use the dimension-five or dimension-six finite
superspace classifiers. The formal polynomial is a coefficient map,
not evaluation on the eight binary vectors. The verifier checks all
49 ordered plane intersections and all seven shared-plane rank-one
preimages as finite supports for the algebraic argument.

## Actual paired point floors close the surviving plane condition

Let v be the unique nonzero binary input annihilating H, represented
in U coordinates, and let y be its physical U input. On B's R slots
both y and y+x evaluate to zero. On K they are complementary because
every B factor evaluates to one at x; I vanishes on W. Therefore

`weight_B(y)+weight_B(y+x)=8`.

Every nonzero actual contraction has rank at least four. The canonical
seven rank pairs at y,y+x are

`(4,4),(4,4),(6,6),(4,6),(4,6),(4,6),(6,4)`.

Only the first two can have both matrix floors satisfied with total
weight eight. Thus v is 1 or 2 in these coordinates, B has weights
four at both paired inputs, and both actual inputs are FLAG. The
physical pairs are `[2,3]` and `[32,33]`. The verifier checks their
types directly from 3-by-3 matrices and checks all 147 paired inputs
across all twenty-one frozen FLAG radicals; every rank-four/rank-four
pair consists of two FLAG inputs.

At any actual FLAG input with one family weight four, every other
family has point weight at least six. Weight four is excluded by the
reviewed [two-tight rank-four theorem](../cross_mode_rank4_pairs19/README.md).
If another weight were five, the near-five profile would force exactly
two weight-five modes with the tight four mode as their middle family,
giving `(5,4,5)`, contrary to the reviewed
[four-weight obstruction](../flag_near5_tight_four_obstruction18/README.md).
Matrix rank already excludes weights below four. This deduction is
conditional on those precise earlier full-decomposition theorems.

Now A's K factors lie in H and hence evaluate to zero at y,y+x.
Its five R slots contribute a common count j, with 0<=j<=5, because
they vanish at x. Its five I slots contribute either zero and five,
or five and zero, since their common W covector evaluates to one at x.
Therefore A's paired weights are

`(j,j+5)` or `(j+5,j)`.

One is at most five. Both paired points are FLAG and B has weight
four at both, so the preceding implication requires both A weights
to be at least six. This contradiction excludes `(5,8,5)`.

The argument permits zero A or C restrictions on R, repeated original
factors and all unspecified full extensions outside W. It fixes no
particular thirteen-term restricted algorithm and introduces no
independent normalization of the three projected factor families.

## Replay and limits

Run `PYTHONDONTWRITEBYTECODE=1 python
proofs/sl3_F_2/flag_near5_eight_obstruction18/verify.py`.
The replay pins the dependencies, rebuilds the formal alternating
kernel, checks all 49 plane intersections, all seven shared-plane
rank-one preimage cases, the actual two-W tensor, all 147 actual
radical pairs and all twelve opposite-weight scalar alternatives.
It invokes no solver and writes only its verification report.

The final data and verifier pins are recorded in `verification.json`.
The separate [independent analytic review](ANALYTIC_INDEPENDENT_REVIEW.md)
checks the full rank-two argument and literal finite supports; root
also replayed that independent audit. No primary data or verifier was
changed by those reviews.
Data SHA-256:
`1608ab70557b0324f41e9b9359af9015e2bc21708b7fd92b798da772126f596e`.
Verifier SHA-256:
`03ee07da53086db5067c336b2b6f0f9c6cafdfd49ae049669a624450550fb18a`.
Successful replay: 0.457905 seconds.

Every finite cover here is over F2. Field-generic portions of the
rank-two argument do not lift the earlier binary restriction-rank
premises or the actual paired-input classification to a new field.
Lean composition and production admission are separate pending steps.
The higher middle-weight near-five branches remain separate research;
no global tensor-rank conclusion follows from this package alone.
