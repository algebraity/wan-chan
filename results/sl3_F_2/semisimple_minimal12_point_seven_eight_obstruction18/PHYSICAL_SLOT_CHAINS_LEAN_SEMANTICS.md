# Full physical-slot minor chains on the original 588 products

The two new Lean gates connect the stored physical matrix minors to the unchanged coefficient-product vector of the twelve original terms. They do not replace any original factor or pass to an independently chosen decomposition.

For term `t`, the source coordinate `49*t + 7*j + k` is the product of its original first and third coefficients in the displayed full eight-coordinate domain bases. `PhysicalSlots.physicalSlotMask` computes a linear readout of this same source using a selector profile for term `t`. The theorem `physical_slot_readout` proves that the readout equals the product of the two mapped full physical coordinates. This is necessary because the analytic certificates take minors after the full domain-basis lift, rather than minors in coefficient-basis coordinates.

`matchesOriginalPhysicalSlots` checks each of the four readouts of every labeled minor against this computed physical mask. The resulting minors vanish by the rank-one identity for the same mapped original factors. `physical_slot_step_consequence` and `physical_slot_chain_sound` then append necessary equations while retaining the same original 588-vector throughout every stage. Zero factors, repeated factors, dependent displayed basis vectors and all full coordinate lifts are allowed; the generic lemmas need no independence or nonzero-factor premise.

`PhysicalMinorChains.OriginalPhysicalMinorChainTarget` records the twelve profiles, both seven-vector full bases, all 256 literal target coefficients and the staged certificates. Its checked `good` predicate includes every encoded step, every physical-mask equality, and a final zero row with right side one. `products_impossible` proves the contradiction on the original 588-vector. `ordinary_impossible` extracts coefficients from the explicitly supplied full-factor span membership and derives all original source equations from the explicitly supplied 256 coefficient identities. It therefore excludes any such twelve-term expression whose finite checked target is good.

The gate is a generic soundness theorem. No literal seven/eight case has yet been exported and checked through this target, and the actual profile/domain normalization and complete seven/eight finite cover remain separate obligations. There is no complete SEM12, tensor-rank, extension-field or production-admission claim.

## Verification and immutable receipts

- `physical_slot_verification.json`: `b0c7d3f2ae4232672930accbbb032a0fe591d7470b736a99f6b433e0a06a8611`; 2.693547 seconds, one freshly compiled source, 7 exact public axiom gates.
- `physical_minor_chains_verification.json`: `1dd01e22baf5a14d7e65f07ff62af9003abd3d231c696fdd1d1f6eafa07a0263`; 3.481576 seconds, one freshly compiled source, 2 exact public axiom gates.

All public axioms are the standard Lean axioms or subsets of them; no new native premise is introduced. Each reproducer authenticates the preserved source, input, dependency object and log inventory before and after compilation, compiles only its new source in an isolated object directory, rejects every compiler error or `sorryAx`, and writes the receipt only after the exact public axiom gates pass. Existing accepted sources and objects were reused without rebuilding completed leaves. No solver was called and production was unchanged.

The source files are `PhysicalSlots.lean` and `PhysicalMinorChains.lean` in the matching Lean directory. Reproducers are `code/sl3_F_2/verify_sem12_seven_eight_physical_slots_lean.py` and `code/sl3_F_2/verify_sem12_seven_eight_physical_minor_chains_lean.py`.
