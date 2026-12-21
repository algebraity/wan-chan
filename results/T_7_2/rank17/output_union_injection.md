# Verified output-flag union support applied to the T_7(2) search

The seventh packet adds 3,003 positive clauses and 60,060 literals over
the sixty existing output flags. It allocates no variables or gates.
The epoch-seven circuit has 12,352 variables and 134,403 clauses.
The [insertion receipt](output_union_injection.json) records the actual
addition and acknowledgment times, packet identities and circuit digest.
The continuing search began at 2026-10-12T04:36:58.460552+00:00 and has
no time limit.

At least eleven of the fifteen tails have a true flag among the four
existing queries 65, 72, 80 and 96. The fifteen nonzero combinations
of these queries have checked contraction-rank lower bounds summing
to 84. For any output word, their true evaluations count exactly eight
times the indicator that some existing flag is true. Summing over the
tails gives 84 <= 8 times the union support, hence support at least eleven.
The argument retains output degree six and both independent input families.

The [analytic proof](../../../proofs/T_7_2/residual_output_contractions/proof.md),
[actual contraction certificate](../../../proofs/T_7_2/residual_output_contractions/certificate.json)
and [universal Lean proof](../../../lean/T_7_2/residual_output_contractions/Union.lean)
identify all fifteen query addresses and their exact inverse-minor bounds.
The new theorem needs only these lower bounds; separate native exact-rank
checks are corroboration.

Every increasing five-tail subset must contain a true existing flag.
It contributes one twenty-literal positive clause, in tail-major then
query-major order. Flag variable 12,293 + 15*j + s retains the original
query and tail allocation. The [literal certificate](../../../proofs/T_7_2/residual_output_contractions/packet_literal_certificate.json)
and [generator](../../../code/T_7_2/output_union.py) fix all 3,003 clauses.

The [joint packet theorem](../../../lean/T_7_2/residual_output_contractions/Packet.lean)
`TanukiT72.ResidualOutputUnion.ordinary_bound_iff_output_union_packet`
preserves all six earlier packets, their original coefficient circuit,
comparators and unchanged XOR flags on one final formula. Its scope is
ordinary length at most seventeen, including zero padding, independent
input factors and arbitrary outputs. The [semantics](../../../lean/T_7_2/residual_output_contractions/semantics.md)
explain both directions and the actual quotient interpretation.

The [fresh 149-source audit](output_union_formal_verification.json) records
147 authenticated original compilations and two fresh kernel checks.
The [independent review](../../../proofs/T_7_2/residual_output_contractions/agent4_packet_review.md),
[immutable binding](../../../proofs/T_7_2/residual_output_contractions/agent4_packet_binding.json)
and [literal checker](../../../proofs/T_7_2/residual_output_contractions/verify_union_literals.py)
authenticate the complete mathematical closure, actual compiler imports
and original ordered literals. The [reproduction instructions](reproduce.md)
provide deterministic candidate generation and fresh public-source checks.
The [live record](status.json) reports the search state; this packet alone
establishes no rank exclusion.

The packet was added at 2026-10-12T06:52:35.143500+00:00 and its unchanged-process
acknowledgments were observed at 2026-10-12T06:53:45.123360+00:00. Exact reconstruction
of the original seven-packet circuit gives DIMACS SHA-256
`00e32f62ca2691ef81429edde662ae34d4f47b21bd6ca6cb12560a6c5552e25b`.
