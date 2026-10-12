# One restricted fixed-output-profile branch

**The explicit restricted CNF is independently RAM-verified UNSAT.** This
supplies no ordinary tensor-rank lower bound and does not exclude every
formula with the displayed output profile.

The branch begins with the exact [eleven-epoch parent](parent_manifest.json).
It removes the 456 input-tail comparator clauses, retaining their 108
variable identifiers as unused reservations. It fixes 143 actual tail
output bits to the [satisfying profile](../output_profile_witness/result.md),
with zero endpoint degrees and degree nine equal to the parity of degrees
one through eight. It additionally fixes 65 old factor-coordinate bits
and 65 old selectors to a systematic parity check of those rows. The five
selected indices are `[0,1,2,3,6]`; the thirteen systematic column masks
are `[1,2,4,8,6,10,16,19,27,28,13,23,30]`.

The [reconstructor](../../../code/P_6_2/fixed_output_profile.py) authenticates
all parent artifacts, the exact removed comparator interval, every fixed
bit, the rank-five output kernel and its actual identity minor. Its
[reconstruction record](reconstruction.json) matches the searched CNF:
21,268 variables, 326,025 clauses, SHA-256
`5a1b5e04b612ee4926d4702318f76624265b0f1ef3b850b26f82c7296655364e`.

The conditional four-process search started at
2026-10-11T15:15:25.316421Z and stopped with inline RAM-checked UNSAT at
2026-10-11T15:15:50.965110Z. A separate
[RAM replay](../../../code/P_6_2/verify_fixed_profile_ram.py) ran from
2026-10-11T15:19:45.026753Z to 2026-10-11T15:20:06.713698Z. Its
[independent verification](independent_ram_verification.json) records solver
exit 20, checker exit zero, 326,025 original clauses and 165,066 accepted
derived clauses. Derived proof events traveled through an anonymous pipe;
none were stored. The authenticated originals were in a sealed memory file.

The [ordinary polynomial circuit theorem](../../../lean/P_6_2/encoding_semantics/Complete.lean)
and the [parent's complete joint theorem](../../../lean/P_6_2/tail_prefix_product_avoidance/Complete.lean)
explain the mathematical tensor and earlier packets. The current negative
result concerns the displayed Boolean restrictions. No complete Lean
refutation of this branch or theorem that every formula with these output
rows reaches all its retained normalizations is claimed here. In particular,
prefix-product absorption can change output rows. The unrestricted tensor
portfolio remains running.
