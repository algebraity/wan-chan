# Verified low input multiplicity caps applied to the T_7(2) search

The eighth packet adds 8,190 signed clauses and 196,560 literals, with
no new variables or gates. The epoch-eight circuit has 12,352 variables
and 142,593 clauses. The [insertion receipt](low_input_injection.json)
records actual addition and acknowledgment times, applied packet identity
and exact circuit digest. The search began at
2026-10-12T04:36:58.460552+00:00 and continues without a time limit.

Each low-six input mask 1, 2 or 3 occurs at most three times among the
fifteen tails of each independent input family. The actual full-output
root restrictions have support lower bounds 13, 14 and 14 respectively.
Mask 1 has one canonical prefix occurrence: its full cap four leaves a
tail cap three. Masks 2 and 3 have no prefix occurrence and full cap three.
The [analytic proof](../../../proofs/T_7_2/residual_low_input_caps/proof.md)
and [three-cover table](../../../proofs/T_7_2/residual_low_input_caps/cover_table.json)
identify the exact internal certificate addresses and both prefix counts.

Every increasing four-tail subset contributes twenty-four signed
literals, with negative signs precisely at the forbidden word's set
bits. The [literal certificate](../../../proofs/T_7_2/residual_low_input_caps/packet_literal_certificate.json)
and [generator](../../../code/T_7_2/low_input_caps.py) fix the order:
first family, second family; masks 1, 2, 3; lexicographic subsets;
increasing six coordinates. All four-tail subsets are included in
both families. Original input slots are tail indices plus two.

The [core proof](../../../lean/T_7_2/residual_low_input_caps/Core.lean)
explicitly splits the seventeen-slot active count into prefix and tails,
proving 13 minus 1 equals 14 minus 2 equals twelve active tails.
The [joint theorem](../../../lean/T_7_2/residual_low_input_caps/Packet.lean)
`TanukiT72.ResidualLowInputCaps.ordinary_bound_iff_low_input_packet`
retains every preceding packet, the original coefficient circuit,
comparators and unchanged sixty output flags, including their union
support, on the same final formula. Its scope includes all ordinary
lengths at most seventeen, independent input factors, arbitrary outputs,
zero and repeated terms. The [semantics](../../../lean/T_7_2/residual_low_input_caps/semantics.md)
explain the exact joint extension and backward coefficient soundness.

The [fresh 151-source audit](low_input_formal_verification.json) records
149 authenticated prior compilations and two fresh kernel checks.
The [independent review](../../../proofs/T_7_2/residual_low_input_caps/agent4_packet_review.md)
and [immutable binding](../../../proofs/T_7_2/residual_low_input_caps/agent4_packet_binding.json)
authenticate the actual cover equations, canonical subtraction, literal
scope and complete original compiler input versions.
The [reproduction instructions](reproduce.md) give the public-source
checks and exact reconstruction command. The [live record](status.json)
reports later search events; this necessary packet establishes no rank
exclusion by itself.

The [independent literal checker](../../../proofs/T_7_2/residual_low_input_caps/verify_low_literals.py)
works directly from the public certificate. The packet was added at
2026-10-12T06:59:16.201156+00:00; acknowledgments were observed at
2026-10-12T06:59:56.717698+00:00. Exact reconstruction of all eight
additions gives DIMACS SHA-256
`aef38e675ce5f3bc2436901f5c944c08d635ac6cb64ad878ae06ef7ea9846d12`.
