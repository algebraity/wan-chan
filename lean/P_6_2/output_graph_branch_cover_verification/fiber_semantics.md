# Checked pooled dependency-mask meanings

The [verification record](fiber_verification.json) authenticates seventeen newly compiled source modules. Their public bytes are identical to the private sources accepted by Lean 4.34.1. Each finite acceptance uses `decide +kernel`; no native decision or external solver is a proof premise.

[SpanPoolChunks.lean](SpanPoolChunks.lean) gives the actual 3,406 projected membership masks and corresponding full dependency masks as fourteen bounded literal blocks. [ConcreteFiber.lean](ConcreteFiber.lean) checks that each projected mask fits in 256 bits and that the associated full mask equals the previously proved actual `FiberMasks.fiberMask` expansion. Each `FiberCheck0000` through `FiberCheck0013` proves acceptance of its complete literal block. These numerical theorems depend only on `propext`.

[FiberGetterAssembly.lean](FiberGetterAssembly.lean) lifts those accepted blocks to their actual getters. Its generic array-zip argument proves equality at every array offset: in-range offsets use the checked paired entry; out-of-range offsets use the equal array lengths and the zero-fiber identity. Fourteen explicit dispatcher cases then establish

\[
\texttt{getDependencyMask}(i)
=\texttt{fiberMask}(\texttt{getProjectedSpan}(i))
\qquad\text{for every natural }i.
\]

This includes the final partial block and every default beyond the saved table. The endpoint `TanukiP62.OutputGraphBranchCover.ConcreteNumeric.fiber_getter_all` depends only on the standard axioms `propext` and `Quot.sound`. It is an unconditional statement about the actual literal getters, rather than a premise asserting that a native check succeeded.

Combining it with the already checked fiber-membership theorem gives the full mask-system dependency meaning: an actual packed eleven-bit word `v` belongs to the dependency mask at `i` exactly when its quotient word `v/8` belongs to the projected mask at `i`. The [common-mask proof](../../../proofs/P_6_2/output_graph_branch_cover_verification/common_mask_meanings.md) and [cached-path proof](../../../proofs/P_6_2/output_graph_branch_cover_verification/cached_masks.md) explain its use. Actual prefix-span meanings still follow from the checked root and edge transitions; a saved pool index alone supplies no such meaning.

The scope is this finite pooled-mask identity and its all-index assembly. Descriptor inclusions, per-node row acceptance, representative code transport, exhaustive syndrome coverage and the final rank endpoint remain separate proof components. The recorded isolated compilation establishes these new modules; final source/object authentication of their imported closure is separately required.
