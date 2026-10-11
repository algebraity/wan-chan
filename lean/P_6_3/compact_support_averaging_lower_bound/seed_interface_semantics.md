# Exact nested-family scope and compact seed averaging

Status: complete conditional interface passed its kernel check and is
promoted byte for byte. Source/object/command provenance is in
[seed_interface_verification.json](seed_interface_verification.json).

[CompactSeedInterfaces.lean](CompactSeedInterfaces.lean) uses every unchanged
original seed basis, canonical K4 and K3 member, referenced plane pair, q,
three-space bound, and seed lower bound. `CompactSeedNatScope` separately
checks that each original natural plane reference is below946, and checks
that the actual referenced pair equals the two-stage canonical family. The
bounded lookup uses reference modulo946; the checked range makes this the
original reference. Natural matrix multiplication modulo3 is generically
cast back to actual F3 multiplication, retaining values two. The conclusion
is equality of the original actual field vector lists, not a proxy code.

`CompactSeedSumValid` checks the exact integer inequalities
12*(threeBound-1) < sum13planeBounds and
39*(seedLower-1) < sum40threeBounds. Given support at least max(8,q) for each
original referenced pair and the actual scope equalities, the frozen
`averaged_lower` theorem with the closed canonical cap12 gives each
three-space bound. Applying it again with cap39 gives the seed lower bound.
These implications quantify exact ordinary length14 formulas with independent
input factors and arbitrary zero or repeated terms. They make no basis rank,
RREF correctness, orbit completeness, or native numerical premise.

All four printed theorem axiom lists contain only `propext`,
`Classical.choice`, and `Quot.sound`. The full finite scope and numerical
thresholds must still be checked; plane support can come from the explicit
verified representative cover rather than unused original target inverse
identities. This module alone asserts no rank conclusion. The analytic
argument is [proof.md](../../../proofs/P_6_3/compact_support_averaging_lower_bound/proof.md).
