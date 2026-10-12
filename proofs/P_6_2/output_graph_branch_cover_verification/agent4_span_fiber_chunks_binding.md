The [binding record](agent4_span_fiber_chunks_binding.json), reproduced by
`python3 -B proofs/P_6_2/output_graph_branch_cover_verification/bind_span_fiber_chunks.py`,
matches all 3,406 projected-span and dependency-mask pairs to the original public
flat table. It checks every literal in the fourteen blocks, including the last
78-entry block, and independently reconstructs each dependency mask by expanding
every projected point into its eight packed-coordinate fibers.

The conditional dispatchers cover indices 0 through 13 exactly and return empty
arrays for every larger natural index. Both getters use the same quotient and
remainder by 256. Thus the partial last block and every index beyond the pool use
zero on both sides of the fiber identity.

The seventeen published isolated compilation records match their checked sources
and objects. [FiberGetterAssembly.lean](../../../lean/P_6_2/output_graph_branch_cover_verification/FiberGetterAssembly.lean)
proves the fiber identity for every natural index, using the fourteen accepted
blocks and the zero-fiber lemma. Reported axioms are `propext` and `Quot.sound`.
Authentication of all imported dependencies is a separate closure audit; this
binding does not establish the complete branch obstruction or a rank conclusion.
