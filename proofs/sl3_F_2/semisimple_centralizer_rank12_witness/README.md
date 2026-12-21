# A genuine twelve-term semisimple centralizer restriction algorithm

Over `F2`, let `V=sl3` with ordered input basis

`E12,E13,E21,E23,E31,E32,E11+E22,E22+E33`.

Write `tau(u,v,w)=tr((uv+vu)w)`. Let `x=64=E11+E22` and
`W=ker(tau(x,-,-))`, with ordered basis `[1,4,64,128]`.
The restriction `tau|W×V×V` has an explicit twelve-term ordinary tensor
decomposition. This is a positive restriction control, not a decomposition of
the full tensor with eighteen terms.

The existing semisimple restriction lower bound is twelve; its exact canonical
record and source hash are pinned in [data.json](data.json). Thus the local
bound is sharp. This package directly proves the upper bound only and does not
replace the existing lower-bound proof.

## An explicit expression

If `q` is a four-bit integer, its bits are the evaluations of a covector on the
ordered basis of `W`. If `a,c` are eight-bit integers, their bits are the
evaluations on the ordered input basis of `V` above. Thus evaluation uses the
ordinary binary dot product, without applying the trace Gram matrix to these
stored covectors.

For the following twelve triples, the asserted identity is

`tau(w,v,z) = sum_t q_t(w) a_t(v) c_t(z)`.

| t | q on W | a on V | c on V |
|---:|---:|---:|---:|
| 1 | 2 | 2 | 63 |
| 2 | 2 | 134 | 5 |
| 3 | 3 | 133 | 4 |
| 4 | 4 | 8 | 48 |
| 5 | 5 | 40 | 16 |
| 6 | 9 | 1 | 128 |
| 7 | 10 | 4 | 133 |
| 8 | 11 | 5 | 156 |
| 9 | 11 | 37 | 24 |
| 10 | 12 | 50 | 10 |
| 11 | 13 | 48 | 8 |
| 12 | 14 | 34 | 26 |

All factors are nonzero, and all second and third factors annihilate `x`.
The expression follows by checking its `4*8*8=256` basis coefficients; both
sides are trilinear. In particular, the sixty coefficients omitted by a
`4*7*7` quotient check are included here. Direct multiplication of the actual
3-by-3 matrices also verifies the identity `W=ker(tau(x,-,-))`.

The data preserves all thirty-six distinct algorithms recovered for the same
first family, rather than just the displayed expression. Each one passes the
same full 256-coefficient check. Discovery used an exhaustive 4096-state
binary affine-preimage search, but the upper-bound proof uses only these
explicit factors and coefficient identities. Completeness of that search is
not a premise.

## Verification and scope

Run:

```sh
PYTHONDONTWRITEBYTECODE=1 python proofs/sl3_F_2/semisimple_centralizer_rank12_witness/verify.py
```

The verifier uses direct row-major 3-by-3 multiplication, imports no project
tensor or Gaussian-elimination helper, and checks all 9,216 identities for
the thirty-six expressions. Own replay passed in 0.037 seconds. Source and
data hashes are recorded in [verification.json](verification.json).
Independent direct-matrix review also passed in 0.141 seconds; see
[INDEPENDENT_REVIEW.md](INDEPENDENT_REVIEW.md). Lean verification is pending.

These expressions do not assert that any of the thirty-six algorithms extends
to a full eighteen-term decomposition. In an eighteen-term decomposition
with exactly twelve selected factors live on `W`, the other six terms vanish
on `W` but must repair the global constraints in the other modes. Those
completion constraints are the remaining target. The full tensor's certified
rank interval remains eighteen to nineteen.

For these particular thirty-six expressions, a completion obstruction is
already visible: exactly three third-mode factors are live on the actual
pencil `[34,64,98]`, whose existing certified restriction rank is ten. Six
additional terms could raise that live count only to nine. This observation
excludes completion of the stored expressions; completeness of all
twelve-term semisimple restriction algorithms is not asserted.
