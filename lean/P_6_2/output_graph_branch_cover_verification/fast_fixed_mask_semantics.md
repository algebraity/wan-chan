The [scoped audit](fast_fixed_mask_verification.json) records the accepted
implementation of the [written fixed-mask partition proof](../../../proofs/P_6_2/output_graph_branch_cover_verification/fixed_mask_chunks.md).
The original shared mask table and all earlier sources remain unchanged.

[FixedMaskFastData.lean](FixedMaskFastData.lean) partitions the 2,048-entry fixed
table into thirty-two literal arrays of length 64 and a finite conditional getter.
Eight check modules contain sixty-four `decide +kernel` theorems, each comparing
both getters at thirty-two actual words.
[FixedMaskFastAssembly.lean](FixedMaskFastAssembly.lean) assembles them to prove
exact equality at every `Fin 2048` word. Substitution into the accepted old theorem
proves that a group bit is set exactly when the actual corresponding linear map
fixes the word. The row checker already bounds every used child candidate by
2,048; that supplies the required domain for substitution.

[FastFixedPilotLookup.lean](FastFixedPilotLookup.lean) changes only the fixed-mask
getter in the existing first-case lookup. Ordinary Lean kernel evaluation accepts
all 175 numerical rows again. Its recorded isolated compilation took 14.52 seconds;
the earlier original-getter pilot took 29.51 seconds. These measurements compare
one actual case and are not a premise of any mathematical theorem.

Every published source is byte-identical to its accepted checked source. The
reported axioms are standard Lean axioms. Authentication of the imported project
closure, all remaining concrete cases and the final rank assembly are separate
obligations.
