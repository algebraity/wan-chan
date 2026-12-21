# Verified high input multiplicity caps applied to the T_7(2) search

The sixth packet adds 50,960 signed clauses and 917,280 literals, with
no new variables. It was added at 2026-10-12T06:35:56.163260+00:00,
following complete formal and independent review. Its acknowledged
epoch-six circuit has 12,352 variables and 131,400 clauses. The search
began at 2026-10-12T04:36:58.460552+00:00 and continues without a time limit.

Each low-six input mask from 8 through 63 occurs at most twice among
the fifteen tails of each input family separately. The bound comes from
the actual full seven-coordinate hyperplane restrictions in the
[internal support certificate](../../../proofs/T_7_2/rank_16_lower_bound/certificate.json).
Their support lower bound is fifteen. Both canonical prefix positions
are active, leaving at least thirteen active tails. Nonzero normalized
tails restrict to zero on a given hyperplane exactly when their word
equals its covector. The independent second-family conclusion follows
by commutativity, without identifying the two families.

The [analytic proof](../../../proofs/T_7_2/residual_hyperplane_tail_caps/proof.md),
[actual cover table](../../../proofs/T_7_2/residual_hyperplane_tail_caps/caps_table.json)
and [full subset scope](../../../proofs/T_7_2/residual_hyperplane_tail_caps/full_subset_scope.md)
explain the count and its literal interpretation. Every increasing
three-tail subset contributes eighteen signed literals, with negative
signs at the covector's set bits. The order is first family, second
family; ascending masks; lexicographic subsets; increasing coordinates.
All three-tail subsets are included in both families.

The joint theorem
`TanukiT72.ResidualTailCaps.ordinary_bound_iff_tail_packet`, with
`chosen j = j` on four output queries, retains all five earlier packets
on the same final formula and auxiliary assignment. It includes arbitrary
ordinary lengths at most seventeen, independent inputs and arbitrary
outputs, including zero and repeated summands. The
[core proof](../../../lean/T_7_2/residual_hyperplane_tail_caps/Core.lean),
[joint packet proof](../../../lean/T_7_2/residual_hyperplane_tail_caps/Packet.lean)
and [semantics](../../../lean/T_7_2/residual_hyperplane_tail_caps/semantics.md)
retain the actual root covers and original coefficient circuit.

The [fresh release audit](tail_hyperplane_formal_verification.json) covers
147 project sources: 145 authenticated original compilations and two
fresh kernel checks. The [independent review](../../../proofs/T_7_2/residual_hyperplane_tail_caps/agent4_packet_review.md),
[immutable binding](../../../proofs/T_7_2/residual_hyperplane_tail_caps/agent4_packet_binding.json)
and [literal checker](../../../proofs/T_7_2/residual_hyperplane_tail_caps/verify_tail_literals.py)
authenticate the mathematical scope, actual compiler inputs and every
ordered clause. No outside rank assertion is a proof premise.

The [public literal certificate](../../../proofs/T_7_2/residual_hyperplane_tail_caps/packet_literal_certificate.json),
[generator](../../../code/T_7_2/tail_hyperplanes.py) and
[insertion receipt](tail_hyperplane_injection.json) identify the exact
packet. Reconstructing the original baseline and six approved additions
gives DIMACS SHA-256
`5d9538f20e314ee67837c623807c9257c573ff5e1bd79c3556a4e370434e8645`.
The [reproduction instructions](reproduce.md) give the public reconstruction
command. The [live record](status.json) reports any later search event;
this necessary constraint packet establishes no rank exclusion by itself.
