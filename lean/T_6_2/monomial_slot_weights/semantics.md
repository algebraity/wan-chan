# Necessary coordinate weights in all three ordinary factor slots

**Status: CHECKED.** `Weights.lean` passed Lean 4.34.1 with mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. Successful source/object hashes,
commands, timestamps and axiom audits are in [verification.json](verification.json).
Printed theorems use only standard `propext`, `Classical.choice`, and
`Quot.sound`, with no custom axiom, `sorry`, or native decision oracle.
The matching analytic proof is `proofs/T_6_2/monomial_slot_weights/proof.md`.

For every ordinary length-r formula for actual multiplication in F2[x]/(x^6),
with arbitrary independent first covectors u, second covectors v and outputs w,
the following necessary counts hold for each index i,k in 0,...,5:

    card {s // u[s,i]=1} >= 6-i
    card {s // v[s,i]=1} >= 6-i
    card {s // w[s,k]=1} >= k+1.

Zero and repeated terms are permitted. These conditions apply to every labeled
solution; they require no selected-term normalization.

The imported truncated quotient and contraction proofs identify the actual
multiplication matrix by x^i. `monomial_minor` checks its submatrix with rows
i,...,5 and columns 0,...,5-i is the identity of size 6-i. The proved
invertible-minor principle therefore gives actual matrix rank at least 6-i.
`linear_eval_single` identifies evaluating an ordinary covector at x^i with
its ith coefficient. The proved first-slot contraction inequality gives
`first_slot_weights`. No exact rank spectrum or outside rank theorem is used.

`swap_inputs` proves actual coefficient invariance under exchanging u and v,
using the target's integer-sum tensor symmetry and field multiplication.
It gives the second-slot bound without identifying the two families.

For output factors, `rev` sends i to 5-i. Its involution and the target identity
T(5-k,j,5-i)=T(i,j,k) are checked on every index. This uses the truncated
integer-equality tensor, with no modular reduction. `coefficient_flip`
therefore proves that (u,v,w) transforms into (rev(w),v,rev(u)) as another
ordinary decomposition of the same target, for every r. Applying the
first-slot weight bound at 5-k gives 6-(5-k)=k+1. This is a proved slot
symmetry of the actual multiplication tensor, not symmetry of a decomposition.

`Clauses.lean` closes the Boolean implementation for thirteen labeled terms.
`mask_bit_exact` checks all 64 monomial coefficient masks and all six coordinates:
a field coefficient is one exactly when the corresponding unsigned mask bit is
true. `true_card` therefore equates the count in each mathematical inequality
with the count of the actual primary SAT bits. `clauses_of_true_count` uses the
checked finite-set partition and subset lemma: at least k of thirteen bits true
implies that every subset of size 14-k contains a true bit. This argument is
generic cardinality arithmetic, without a native decision oracle or enumerating
all clause/assignment combinations. `first_clauses`, `second_clauses`, and
`output_clauses` instantiate the eighteen inequalities for the actual target.

The reviewed generator `code/T_6_2/constraints.py::monomial_weights_packet`
uses all thirteen indices 0,...,12, with minimum 6-i in the first and second
slots and k+1 in the output slot. It emits every corresponding positive subset
clause, 7,140 clauses and no fresh variables. The index-zero term is included;
selected-term normalization is unnecessary for these necessary conditions.
The Python variable-numbering implementation is manually reviewed against these
interfaces, rather than parsed or executed by Lean. Existing solver calibration
remains a separate operational check. This packet proves necessary clauses;
it does not itself prove rank-thirteen UNSAT.
