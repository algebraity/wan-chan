# A proved member permutation preserves activity caps

Status: complete generic analytic argument with a successful complete-file scratch Lean check and standard axioms only. Public promotion, numerical alignment and permutation-table scope remain separate obligations. The frozen row-inclusion helper is imported without modification.

For an explicit family of row matrices \(K_t\), define activity at a coordinate functional \(h\) by existence of a row with nonzero dot product with \(h\). Its activity count is the sum of the zero-or-one indicators over all member indices \(t\).

Let \(\pi\) be a proved permutation of those finite indices. The family \(K_{\pi(t)}\) has exactly the same activity count as \(K\), because summing an indicator over a bijection only reorders the same finite sum. It therefore has the same `ActivityCap`, including the zero-functional case.

Suppose another actual-field family \(C\) has explicit row inclusions

\[
C_{t,a,j}=\sum_bW_{t,a,b}K_{\pi(t),b,j}.
\]

The [checked row-inclusion argument](../activity_cap_transfer/proof.md) transfers the cap from the permuted family to \(C\). Composing the two implications transfers the original cap of \(K\). An inverse for \(W\) and equality of row spaces are unnecessary.

The matching generic helper takes \(\pi\) as an actual `Equiv.Perm`, so its bijectivity is a proved premise. A generated index table can provide such a permutation only after its bounds and inverse identities have been checked. In the retained same-color three-space alignment, each actual embedding family must also satisfy its field row-inclusion identities against the permuted common coordinate-kernel family. The generic argument does not prove those identities or their full finite table scope merely by naming the alignment.

The new Lean interfaces are `activity_count_reindex`, `activity_cap_reindex`, and `activity_cap_of_permuted_row_inclusion`, in namespace `TanukiP63.Support`. They apply to arbitrary finite family sizes and actual \(\mathbb F_3\) values. No basis-reduction, orbit-completeness or clausal-search premise is used.
