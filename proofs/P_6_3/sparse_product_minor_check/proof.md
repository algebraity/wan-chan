# Sparse product entries and natural-number minor certificates

Status: complete analytic implication with a successful complete-file generic Lean check, using standard axioms only, publicly promoted in [SparseMinorCheck.lean](../../../lean/P_6_3/sparse_product_minor_check/SparseMinorCheck.lean) with a matching [semantic audit](../../../lean/P_6_3/sparse_product_minor_check/semantics.md). No whole finite plane batch or rank conclusion is asserted by this generic bridge. The retained typed data and their bindings are unchanged.

The actual full polynomial tensor over \(\mathbb F_3\) has coefficient \(T_{i,j,k}=1\) when \(i+j=k\) and zero otherwise, with input indices 0 through 5 and output indices 0 through 10. For an explicit input list \(e_a\), the product matrix entry is

\[
M_{k,(a,j)}=\sum_{i=0}^{5}e_{a,i}T_{i,j,k}.
\]

At most one summand is nonzero: its index must be \(i=k-j\). Therefore the entry equals \(e_{a,k-j}\) when \(j\le k\) and \(k-j<6\), and zero otherwise. This evaluates each monomial-column coefficient from at most one input coefficient. A column for a general polynomial can have several nonzero output entries; no one-nonzero-column claim is made.

This sparse formula is an equality for the actual full product matrix. For the valid index, uniqueness follows from \(i+j=k\). If no valid index exists, every term in the defining sum vanishes. It is valid for every input list and all field values, including coefficient 2; it is not a change of tensor or a Boolean approximation.

For naturals \(a_i,b_i,c\), if

\[
\left(\sum_i a_i b_i\right)\bmod3=c\bmod3,
\]

then their actual field casts satisfy \(\sum_i\overline{a_i}\,\overline{b_i}=\overline c\) in \(\mathbb F_3\). Natural-number casting preserves the finite sum and products. Equality of natural residues modulo 3 is exactly equality of their casts to \(\mathbb Z/3\mathbb Z\). This statement makes no bit-parity or characteristic-two assumption.

Consequently, if natural matrices \(A\) and \(B\) satisfy

\[
\left(\sum_k A_{i,k}B_{k,j}\right)\bmod3
=\begin{cases}1&i=j,\\0&i\ne j,\end{cases}
\]

for every actual matrix index, their field-cast matrices multiply to the identity. This proves either a left or right inverse depending on the supplied matrix order; no unverified inversion algorithm is a premise.

Every actual field element \(z\in\mathbb F_3\) has its unique representative \(\operatorname{val}(z)\in\{0,1,2\}\), whose cast is \(z\). Applying the preceding matrix theorem to the representatives of actual field matrices therefore proves the original field identity. The checker may evaluate natural-number dot products and reduce each final sum modulo three, while the conclusion remains an equality of the original field matrices.

For a retained plane witness, flatten a restricted multiplication column as \(6a+j\), with \(a\in\{0,1\}\) and \(j\in\{0,\ldots,5\}\). The sparse formula computes every selected actual product-minor entry. Its natural representative is thus equal to the natural representative of the original product minor. A natural-number product-identity check against the retained inverse proves the original actual output-minor inverse identity. The same generic cast bridge proves the retained two-by-two input left-inverse identity. Together they establish the original `CompactPlaneValid` predicate and its already checked support lower bound \(\max(8,q)\).

The generic proof approves no numerical batch on its own. Each retained witness must still satisfy the actual natural modular identity; the finite index cover and all embedding, incidence, transport and pair-containment identities remain separate obligations. Successful checking of a faster evaluator is not a substitute for those identities or for the final full-formula existence bridge.

The same-color plane structure stores the same actual fields as the compact plane structure: two input vectors, the minor dimension, actual row and column selectors, the output inverse, input coordinate selectors, and the input inverse. An explicit field-by-field copy therefore lets the same generic checker and support theorem apply to each unchanged same-color witness. This conversion copies actual field data without recomputing a basis or changing any retained array. Its conditional support conclusion is \(\max(8,q)\) on the original same-color witness's two actual input vectors, for every exact ordinary formula at any length. The same-color finite checks still have to prove the modular predicate for whichever base witnesses the final explicit cover uses.

The same casting argument also proves arbitrary matrix-product equalities. If \((\sum_k A_{i,k}B_{k,j})\bmod3=C_{i,j}\bmod3\) for every actual index, the field casts satisfy \(\overline A\,\overline B=\overline C\). If the two sides are sums with different intermediate dimensions, equality of their residues proves equality of the two field matrix products. Applying this to the actual matrices' unique natural representatives proves the original field identities. This supplies a sound fast checker for explicit basis embeddings, row-inclusion alignments and transported-list inclusions, with no matrix-inversion or basis-algorithm correctness premise.
