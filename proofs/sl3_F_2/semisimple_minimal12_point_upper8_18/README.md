# A twelve-live SEM restriction has selected point weight at most eight

For an ordinary at-most-eighteen-term decomposition of actual `sl3(F2)`,
fix a rank-four semisimple input `x` with radical `W`. If a selected family
has exactly twelve live terms on `W`, then its weight at `x` is at most
eight. This uses the analytically proved universal no-FLAG-weight-five
theorem, whose final Lean composition is still pending.

The intermediate statement is useful independently of that theorem:
**a selected twelve-live SEM family with weight at least nine at `x`
must have weight five at some FLAG input in `W`.** No minimum-six code,
factor distinctness, or nonzero ansatz is used. The proof retains repeated
first covectors. It does not raise the ordinary rank of the SEM restriction
above its sharp value twelve.

## Count variables and seven rank-ten pencils

Normalize to `x=64` and the ordered radical basis `W=[1,4,64,128]` using
one of the twenty-eight checked actual automorphisms. The selected live
terms restrict to twelve nonzero four-bit covectors. Write `n_q>=0` for
their multiplicities, `q=1,...,15`, with total twelve. The selected point
weight is

`k=n4+n5+n6+n7+n12+n13+n14+n15`.

The canonical three FLAG inputs have local coordinates `1,2,7` (physical
`1,4,69`). The existing actual pencil bounds give the following seven
inequalities. A rank-ten pencil allows at most two of the twelve live
covectors to vanish on it.

| Local pencil inputs | Covectors vanishing on the pencil |
|---|---|
| `[3,8,11]` | `[3,4,7]` |
| `[3,12,15]` | `[3,12,15]` |
| `[5,10,15]` | `[5,10,15]` |
| `[5,11,14]` | `[7,10,13]` |
| `[6,9,15]` | `[6,9,15]` |
| `[6,11,13]` | `[7,9,14]` |
| `[3,5,6]` | `[7,8,15]` |

Summing the first six inequalities yields

`k + 2(n7+n15+n3+n9+n10) <=12`.

Let `m=n7+n15+n3+n9+n10`. If `k>=9`, integrality implies `m<=1`.
Thus these five multiplicities are either all zero or exactly one of them
is one: six possibilities. Each of the six other odd covector counts
`n4,n5,n6,n12,n13,n14` is at most two, by its individual pencil
inequality. The seventh inequality also gives `n8<=2`.

Only four counts remain free: `n1,n2,n8,n11`. Their nonnegative sum is
fixed by the total twelve. This gives the complete small parameter cover:

* six choices for the five special counts with sum at most one;
* six odd counts in `{0,1,2}`, retaining only `k>=9`;
* four remaining even counts with the forced total and `n8<=2`.

There are exactly 7,555 such parameter tuples. The construction is a
superset of the possible covector multisets: it does not assume the
remaining individual pencil inequalities or point floors in advance.

## Complete static elimination

[data.json](data.json) lists every tuple and an explicit reason:

| Reason | Tuples |
|---|---:|
| Actual point matrix-rank floor violated | 5,603 |
| Existing actual pencil rank floor violated | 1,880 |
| A FLAG point has weight five | 71 |
| All three FLAG points have weight four | 1 |

The last tuple has `k=12` and first family
`[4,4,5,5,6,6,12,12,13,13,14,14]`. It is exactly the impossible core
from the independently reviewed
[three-FLAG-four obstruction](../sem12_three_FLAG4_obstruction18/README.md).
That proof uses the full ordinary restriction, minimal twelve-live
pair independence, tight slice domains, and an explicit two-coefficient
functional. It does not use no-FLAG-five, so there is no dependency cycle.

Consequently any remaining high-weight family must be one of the 71
tuples with a FLAG weight five. The analytically completed
[FLAG-five exclusion](../flag_near5_exclusion18/README.md) rules out
those tuples in every ordinary length at most eighteen, proving `k<=8`.
Its Lean composition and the present bound's Lean bridge remain pending;
no production clauses are added here.

## Coverage, zeros, and transport

The twelve selected restricted covectors are nonzero by definition of
live count. Original full factors may be repeated or zero outside the
selected live set; the argument never removes possible covector
multiplicities. Every selected factor vanishing on `W` also vanishes on
each point or pencil used above, so omitted slots cannot repair any of
these particular point or pencil deficits. All opposite factors remain
free until the inherited three-FLAG-four obstruction is invoked.

Every semisimple input is covered by the literal actual-tensor
normalizations already frozen with that inherited proof. The verifier
checks their full 512 tensor coefficients, the radical images, and all
three FLAG images. No arbitrary `GL8` normalization is presumed.

Run:

```sh
PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_minimal12_point_upper8_18/verify.py
```

The verifier reconstructs the complete 7,555-tuple cover and every static
point/pencil/FLAG witness. The finite rank-ten pencil bounds and the
three-FLAG-four/no-FLAG-five mathematical proofs are explicit inherited
dependencies. This package uses neither the exploratory 1,583-code
classification nor its 213 orbits. No solver is called. Own replay passed
in 1.699 seconds; independent replay passed in 1.000 seconds and is recorded
in [INDEPENDENT_REVIEW.md](INDEPENDENT_REVIEW.md). Lean composition is
pending; the certified global interval remains eighteen to nineteen.
