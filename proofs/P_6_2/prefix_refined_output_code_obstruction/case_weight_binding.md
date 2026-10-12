# Bind a concrete tree's weights to its representative code

Let `r` be the actual representative record selected by the checked finite
cover, with saved generator `G`, invertible domain map `D` and ordered weight
array `W`. The representative certificate proves, for every `q < 256`,

\[
W[q]=\operatorname{wt}(G(D(q))).
\]

Let `C` be the concrete lookup for the saved failed tree selected at that same
representative address. Its row predicates use the function `C.weight`. The
remaining weight binding is the actual bounded equality

\[
C.\operatorname{weight}(q)=W[q]\qquad(q<256).
\]

This equality can be proved from literal array equality and the exact getters,
or checked entry by entry. It can also hold by definition if the lookup directly
uses the representative's checked array. A source hash or agreement of two
native scripts cannot substitute for the equality in the formal implication.
Combining it with the representative theorem gives the true thirteen-coordinate
codeword weight at every label used by the tree. In particular, every basis
bound and selected-query bound in the checked rows has that meaning.

The [representative graph transport](representative_code_transport.md) yields
an embedding `F` satisfying `R(F(q)) ≤ wt(G(D(q)))`. The displayed equality
therefore supplies exactly `R(F(q)) ≤ C.weight(q)`. The conditional failed-tree
theorem for that concrete lookup refutes this embedding. This is the required
connection between independently accepted matrix/weight certificates and row
predicates; accepting both numerical components without this connection would
not establish the obstruction.

The finite cover must separately bind its destination to the actual selected
record's family, normalized point set and syndrome-column multiplicities.
Family-local normalized indices and global vertex addresses must be connected
through the exact family offsets. These target bindings select the actual
matrix and code used in the graph transport; a bounded case-index field alone
does not prove them. Saved profile rows and domain-point arrays may also be
authenticated, but any metadata not used in the mathematical implication need
not be an extra logical premise. No coordinate is compressed, and zero or
repeated generator rows remain permitted.
