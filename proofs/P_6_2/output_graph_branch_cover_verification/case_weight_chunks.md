# Sixteen-entry chunks of the actual case weights

Let `W` be one case's actual 256-entry weight array, with original total getter
`getWeight(q)=W.getD q 0`. An additive layout gives sixteen literal arrays of
sixteen entries. For each `b < 16` and `j < 16`, the chunk entry must equal
`W[16*b+j]`. A balanced dispatcher selects chunk `b` and returns the empty array
for `16 ≤ b`. Define its total getter by selecting block `q/16` and offset
`q%16`, with element fallback zero.

For `q < 256`, its quotient is below sixteen and its remainder is below sixteen.
The exact dispatcher and chunk-entry bindings therefore give the original
weight at `q`, using `16*(q/16)+q%16=q`. For `256 ≤ q`, the quotient is at least
sixteen, so the new getter returns zero from its empty fallback block. The
original getter also returns zero because its array has length 256. Thus the
two total getters are equal at every natural index, not only at the indices
used by valid tree rows.

Replacing only the weight function in a case lookup by this equal function
preserves the complete lookup by function extensionality. Consequently every
original row predicate, payload row predicate and root property remains equal
to its previous proposition. Alternatively one may substitute the getter
equality into every basis and selected-query bound directly. All earlier depth,
prefix, table, query and edge checks are retained unchanged.

The same equality transfers the [actual representative weight
binding](../prefix_refined_output_code_obstruction/case_weight_binding.md): the
new value is still the true thirteen-coordinate codeword weight. Exact
256-entry binding and total-dispatch semantics must be proved before using
acceptance with the new getter. Native data agreement alone is not the
mathematical equality. This layout reduces repeated evaluation of one large
array without supplying a new constraint or a new rank premise.
