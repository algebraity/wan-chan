# Verified input-union support applied to the T_7(2) search

The ninth packet adds 18,876 positive clauses and 270,270 literals,
with no new variables, gates or flags. The epoch-nine circuit has
12,352 variables and 161,469 clauses. The [immutable insertion receipt](input_union_injection.json)
records the actual addition at 2026-10-12T13:04:00.585952+00:00 and the
observed acknowledgments at 2026-10-12T18:35:15.395682+00:00.
The search began at 2026-10-12T04:36:58.460552+00:00; the
[live record](status.json) supplies subsequent events and any stop time.

In each independent input family, at least nine of the fifteen residual
tails have a nonzero first-two-coordinate word, and at least eleven
have a nonzero first-three-coordinate word. The actual contraction
lower bounds for the three nonzero two-bit queries sum to eighteen;
each nonzero two-bit word is detected twice. The seven nonzero three-bit
queries have lower bounds `[6,6,6,5,6,6,6]`, summing to forty-one;
each nonzero three-bit word is detected four times. Thus their support
sizes are at least `ceil(18/2)=9` and `ceil(41/4)=11`.
The [analytic proof](../../../proofs/T_7_2/residual_input_flag_unions/proof.md)
and [contraction certificate](../../../proofs/T_7_2/residual_input_flag_unions/certificate.json)
retain the actual degree-six coordinate and the rank-five fourth query.

For every increasing seven-tail subset, a clause requires one true
primary input bit among coordinates zero and one. Every increasing
five-tail subset similarly requires one true bit among coordinates
zero, one and two. The [literal certificate](../../../proofs/T_7_2/residual_input_flag_unions/packet_literal_certificate.json)
and [generator](../../../code/T_7_2/input_flag_unions.py) use family order
first then second, the two-bit block before the three-bit block,
lexicographic subsets, and tail-major then bit-major literal order.
The original summand index is the tail index plus two. Both families
are constrained separately; no equality between input factors is imposed.

The [core formalization](../../../lean/T_7_2/residual_input_flag_unions/Core.lean)
checks the finite detection counts and proves both support bounds.
The [joint theorem](../../../lean/T_7_2/residual_input_flag_unions/Packet.lean)
`TanukiT72.ResidualInputUnion.ordinary_bound_iff_input_union_packet`
extends one final ordinary formula to satisfy the original coefficient
circuit and all nine packets together. It preserves the original
comparators and the same sixty output flags. Its scope includes every
ordinary length at most seventeen, independent input factors, arbitrary
outputs, zero and repeated terms. The [semantic correspondence](../../../lean/T_7_2/residual_input_flag_unions/semantics.md)
explains both extension and backward soundness.

The [153-source release audit](input_union_formal_verification.json)
contains 151 authenticated accepted compilations and two fresh kernel
checks. The [independent review](../../../proofs/T_7_2/residual_input_flag_unions/agent4_packet_review.md)
and [immutable binding](../../../proofs/T_7_2/residual_input_flag_unions/agent4_packet_binding.json)
authenticate every literal and the complete original compiler input
versions. The [independent literal checker](../../../proofs/T_7_2/residual_input_flag_unions/verify_input_union_literals.py)
and [reproduction commands](reproduce.md) allow public-source checking.

Public-certificate reconstruction and comparison with the retained
approved packets both give the ordered epoch-nine DIMACS SHA-256
`5799c377c8e358c23b656cc1fe2f72a216f3bf575570d3a1184f41df0e23c050`.
This necessary constraint packet establishes no rank exclusion by itself.
