# Selected Hankel column coordinates

**Status: APPLIED_VERIFIED.** No satisfiability or rank conclusion follows
from this addition. The tensor search remains running.

The five selected factor columns are retained. For each distinct selected
tail index, its actual coordinate column is the unit at its first selected
position. Repeated selections have zero coordinate rows. Combining equal
selection rows and then assigning the selected columns their units preserves
the product `B Z = D`. This holds for zero and dependent selected columns;
no rank-five or nonzero premise is needed.

The [analytic proof](../../../proofs/P_6_2/hankel_selected_column_coordinates/proof.md),
[field construction](../../../lean/P_6_2/hankel_selected_column_coordinates/Field.lean),
[exact Boolean semantics](../../../lean/P_6_2/hankel_selected_column_coordinates/Packet.lean),
[complete joint equivalence](../../../lean/P_6_2/hankel_selected_column_coordinates/Complete.lean),
[semantic explanation](../../../lean/P_6_2/hankel_selected_column_coordinates/semantics.md),
[complete 92-module audit](../../../lean/P_6_2/hankel_selected_column_coordinates/verification.json),
and [fresh independent compilation](formal_verification.json) check the
mathematical construction. The joint theorem includes all prior packets,
including the output parity lines. It retains every pre-Hankel value,
`B`, every selector and every first quotient XOR value; only `Z` and its
dependent factor products and later XOR states are reselected. Printed
dependencies contain only the standard logical axioms.

The [emitter](../../../code/P_6_2/hankel_selected_column_coordinates.py),
[literal audit](../../../lean/P_6_2/hankel_selected_column_coordinates/emitter_audit.json),
[independent native review](../../../proofs/P_6_2/hankel_selected_column_coordinates/agent4_review.md),
and [formal binding addendum](../../../proofs/P_6_2/hankel_selected_column_coordinates/agent4_formal_binding.md)
bind the existing selectors and coordinates to all 1,001 emitted clauses.
There are 65 binary first-unit clauses, 260 ternary later-unit clauses and
676 ternary duplicate-row clauses, totaling 2,938 literal occurrences.
No variables are added.

The ordinary tensor search started at 2026-10-11T13:19:53.153060Z and has
not stopped. This addition was applied as epoch 10 at
2026-10-11T14:54:26.705596Z, giving 21,268 variables and 326,156 clauses.
All twenty original processes acknowledged it with their learning retained.
The [injection record](injection.json) records timing, packet digest and
bound artifact hashes. The [exact reconstruction](../rank16/epoch10_reconstruction.json)
authenticates every ordered original clause. A terminal refutation still
requires independent RAM replay and a final formal-scope audit.
