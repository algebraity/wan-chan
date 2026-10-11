# Natural nested dot products prove the actual pair annihilations

Status: complete generic analytic bridge. The full scratch Lean helper passed with standard axioms only; public promotion remains pending. All 16,218 actual finite record checks remain pending and separate. The frozen original pair data and actual `PairRecordValid` conclusion are unchanged. This result supplies no lower bound by itself.

For an actual field matrix \(P\in M_6(\mathbb F_3)\), input vector \(x\in\mathbb F_3^6\) and coordinate \(i\), define the natural residue
\[
y_i=\left(\sum_{j=0}^{5}\operatorname{val}(P_{ij})\operatorname{val}(x_j)\right)\bmod3.
\]
Casting \(y_i\) into \(\mathbb F_3\) gives exactly \((Px)_i\). Indeed, apply the [checked modular dot-product bridge](../sparse_product_minor_check/proof.md) to the six natural coefficient values, and use idempotence of reduction modulo three. Each field value is recovered from its canonical value by the checked field cast law.

For an actual covector \(h\in\mathbb F_3^6\), a natural check
\[
\left(\sum_{i=0}^{5}\operatorname{val}(h_i)y_i\right)\bmod3=0
\]
therefore proves \(h(Px)=0\). A second application of the modular dot-product bridge converts the outer natural sum to a field sum; the inner cast identities replace every \(y_i\) by the actual input image coefficient. Both moduli concern genuine arithmetic modulo three. No binary XOR identity is used.

The new `PairRecordNatValid` predicate retains exactly the original selected seed, transport and decoded endpoint covectors. It requires the selected seed's assigned lower bound to be at least thirteen, and requires the displayed outer residue check for each of its four vectors and each of the two endpoints. The generic soundness theorem converts these eight checks to the frozen actual field annihilation statements in `PairRecordValid`, with the same seed lower comparison.

The finite verification domain is the immutable `Fin 16218` original record table. Every record's eight actual nested-dot checks and seed lower comparison must be checked, or inherited through a separately proved exact scope mechanism. The [record-support implication](../same_color_pair_support/proof.md) still independently requires all selected seed support theorems, actual full-product transports and compensated output inverses, and the complete structural required-pair coverage. Natural annihilation soundness proves none of those remaining premises.
