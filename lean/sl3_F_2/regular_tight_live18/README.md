# Actual regular and semisimple tight radical-live bounds

`Rec.tight_live` applies the generic strict radical-live theorem to the
182 other rank-six inputs and 28 semisimple rank-four inputs. A tight
weight-six occurrence forces both opposite two-dimensional radical live
counts to at least nine. A tight weight-four semisimple occurrence forces
both opposite four-dimensional radical live counts to at least thirteen.
Both assertions hold for every ordinary decomposition of length at most
nineteen, with zero and repeated factors permitted.

`Geometry` proves that the fixed physical basis rows span the actual
contraction radical. It derives the regular restriction rank-eight floor
from each exact inherited pencil witness, and the semisimple rank-twelve
floor from the existing centralizer certificates. `Records` checks all
210 sorted records in 21 small kernel batches. `Main` translates these
subspace bounds to the exact basis live counts and supplies the positive
guard `weight_A(x)>=d+1 OR opposite_live>=rho+1` in every mode.

This formalizes
[`proofs/sl3_F_2/regular_tight_live18`](../../../proofs/sl3_F_2/regular_tight_live18/README.md).
There are no new native premises or `sorry`. Actual mixed-record theorems
use the existing seventy pencil certificates and the existing `E12` and
`H1` certificates with the three standard axioms. The generic strict
argument uses only standard axioms. `verification.json` records kernel
compilation and source hashes. The separate `regular_tight_live_capacity18`
directory supplies the fresh complete CNF model; these necessary conditions
do not settle ordinary tensor rank eighteen versus nineteen.
