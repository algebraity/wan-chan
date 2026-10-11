# Activity counts under proved member permutations

Status: the conditional helper passed its complete scratch kernel check and
is promoted byte for byte. Source/object/command provenance is recorded in
[verification.json](verification.json).

[ActivityPermutation.lean](ActivityPermutation.lean) takes an actual finite
`Equiv.Perm`, uses reindexing of the finite indicator sum to preserve
`activityCount`, and transfers the original `ActivityCap`. Its third theorem
combines this with the frozen actual-field row-inclusion theorem. It retains
the same family members modulo the proved permutation, including the zero
restricted functional, and preserves every actual F3 coefficient.

This generic implication proves no concrete permutation table, inverse law,
C/D alignment, or finite numerical dataset. Those exact field and scope
premises remain separate. All three printed theorem axiom lists contain only
`propext`, `Classical.choice`, and `Quot.sound`. No search packet or new rank
result is approved. Matching analytic proof:
[proof.md](../../../proofs/P_6_3/activity_cap_permutation/proof.md).
