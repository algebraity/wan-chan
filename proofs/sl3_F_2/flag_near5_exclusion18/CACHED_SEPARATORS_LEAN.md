# Shared exact separator checks

The modules `EncodedBilinear.lean` and `CachedSeparators.lean` provide a standard-three-axiom interpreter for literal binary tensor separators. No new native computation premise is introduced.

For a 196-bit functional `h` and first covector `q`, the associated 7 by 7 matrix has entry `(i,j)` equal to the sum of the four coefficient bits `h[k,i,j] q[k]`. The generic two-mode separator theorem rewrites the functional of a rank-one tensor as `bᵀ M c`. If this is zero for all pairs of vectors in the displayed domain bases, linearity extends it to every pair of factors in their spans. Summing over the original thirteen slots gives zero on the displayed decomposition, while a separately checked target value of one gives a contradiction.

The encoded interpreter checks each literal row matrix against that ordinary field matrix once. It checks each reused pair of domain bases using Boolean dot products, and proves that those Boolean tests equal the field bilinear expression. `cached_separator_pairs` then requires, for every occurrence, the exact functional, first covector, left basis and right basis indices. Reuse therefore does not identify unrelated slots or change either full factor domain.

`CompletionCapacities.lean` is a separate actual-context corollary of the previously checked inside point floors and live-eleven theorem. It bounds domain capacities from below for any first-code index and either original opposite family. Its actual theorem has exactly the inherited actual four axioms; it does not assume a line catalogue, marker assignment, nonzero factor or no-FLAG-five conclusion.

The source-vector minor engine remains separate: actual ordinary coefficients instantiate every zero minor on the same original coefficient vector. Shared linear separators do not create additional product or rank assumptions.
