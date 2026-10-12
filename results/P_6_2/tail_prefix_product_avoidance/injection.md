# Tail products avoid the three prefix products

**Status: APPLIED_VERIFIED.** The ordinary rank-sixteen search remains
running, without a satisfiability or rank conclusion.

An exact shaped formula can absorb every tail product equal to one of the
three prefix products into that prefix's output. Replacing each absorbed
tail by the zero-output product `e1 e0^T` retains the tensor, all prefix
evaluations and nonzero input rows. Sorting complete tail triples and
rebuilding their auxiliary states gives one model of every prior packet.
The construction may change old primary values; its claim is simultaneous
existence of a normalized model.

The actual nonzero rank-one Hankel products over F2 are exactly the three
prefix products. The normalized tail products therefore have nonzero
columns in the 25-coordinate Hankel quotient. Every factorization `D=BZ`
then has a nonzero coordinate column for each tail. No ordinary lower-sixteen
bound, factor-column independence or exact rank-five premise is used.

The [analytic proof](../../../proofs/P_6_2/tail_prefix_product_avoidance/proof.md),
[actual classification](../../../lean/P_6_2/tail_prefix_product_avoidance/Classification.lean),
[constructive absorption](../../../lean/P_6_2/tail_prefix_product_avoidance/Normalization.lean),
[common tail sorting](../../../lean/P_6_2/tail_prefix_product_avoidance/Sorting.lean),
[exact clause semantics](../../../lean/P_6_2/tail_prefix_product_avoidance/Packet.lean),
[complete joint theorem](../../../lean/P_6_2/tail_prefix_product_avoidance/Complete.lean),
[semantic explanation](../../../lean/P_6_2/tail_prefix_product_avoidance/semantics.md),
[complete 97-module audit](../../../lean/P_6_2/tail_prefix_product_avoidance/verification.json),
and [fresh independent compilation](formal_verification.json) check the
mathematics. The joint theorem includes the output parity relations,
actual-column selectors and selected-coordinate refinement. Printed
dependencies contain only the standard logical axioms.

The [emitter](../../../code/P_6_2/tail_prefix_product_avoidance.py),
[literal audit](../../../lean/P_6_2/tail_prefix_product_avoidance/emitter_audit.json),
[independent native review](../../../proofs/P_6_2/tail_prefix_product_avoidance/agent4_review.md),
and [formal binding addendum](../../../proofs/P_6_2/tail_prefix_product_avoidance/agent4_formal_binding.md)
bind all actual primary patterns, quotient dyads and old coordinate bits.
The packet adds 39 twelve-literal primary exclusions and 13 five-literal
nonzero-coordinate clauses: no variables, 52 clauses and 533 literals.

The twenty-process search started at 2026-10-11T13:19:53.153060Z and has
not stopped. Epoch 11 was added at 2026-10-11T15:01:00.614354Z, giving
21,268 variables and 326,208 clauses. All original processes acknowledged
the addition with their learning retained. The [injection record](injection.json)
contains timing, packet digest and every bound artifact hash; the
[exact reconstruction](../rank16/epoch11_reconstruction.json) authenticates
all ordered original clauses. Any terminal refutation still requires
independent RAM replay and a final formal-scope audit.
