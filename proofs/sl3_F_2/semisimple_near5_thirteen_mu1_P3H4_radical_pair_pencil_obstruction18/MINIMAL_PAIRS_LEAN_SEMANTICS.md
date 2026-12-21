# Scope of the minimal-pair Lean foundation

The analytic argument absorbs one nonzero relation among nine original
ordinary terms, obtaining an eight-term representation of an actual pencil
whose ordinary tensor rank is at least eight. It then needs linear
independence of the full pair products in that minimal eight-term
representation. Pairwise distinctness alone would not justify this step.

The new theorem
`Decomp.pairColumns_linearIndependent_of_le_rank`
proves exactly the required generic minimality implication. For any ordinary
binary decomposition D of length r, the sole extra premise is
`r≤rank(D.eval)`. Since D itself represents its value with r terms, this
means it is minimal. The conclusion is linear independence of the entire
family of original full outer products A_t tensor B_t. There is no rank-one
projection, fixed factor choice or finite catalogue premise. The AC and BC
versions use proved mode permutations of that same ordinary expression.

For an arbitrary linear relation, each binary scalar is zero or one. The
nonzero coefficients therefore give an actual subset S of original slots
whose full pair products sum to zero. If S is nonempty, choose one of its
original slots. `Tensor3.hasRankLE_absorb` explicitly changes the opposite
ordinary factor on the other slots and removes that slot, while preserving
the entire tensor. It produces a rank-at-most-r−1 ordinary expression. The
minimality premise forbids this. Thus every coefficient was zero, proving
full linear independence rather than just distinctness.

The statement permits zero factors and repetitions. It does not omit or
pre-normalize them; if such values gave a pair relation, the same absorption
proof would contradict minimality. No global lower-eighteen theorem,
SEM13 statement, FLAG theorem, solver result or new native premise appears.
All three theorem axiom sets are the standard three.

This source does not yet construct the particular absorbed eight-term
expression from the actual P3/H4 nine terms. In particular it does not
silently identify the modified factor in that absorption with an original
factor. The actual pencil lower bound, precise original relation transport,
single-supported second relation and resulting tensor support contradiction
remain explicit future bridge obligations. It is a verified reusable
foundation, not a completed actual P3/H4 exclusion or a new global rank bound.
