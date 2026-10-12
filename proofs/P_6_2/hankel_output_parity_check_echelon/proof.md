# Leading-zero normalization of the output parity check

Status: complete constructive analytic refinement of the [output-parity-check factorization](../hankel_output_parity_check_factorization/proof.md). Formal verification and literal binding are required for certified use. No rank-five premise about \(D\) or \(B\) is used.

Keep the actual output matrix \(X\) and Hankel quotient \(D\) fixed. As in the linked proof, choose a surjective five-by-thirteen syndrome matrix \(H\) with \(\ker H=\operatorname{range}X\), and a factor \(A\) with \(D=AH\). Choose its five actual column indices by scanning positions zero through twelve in order, retaining a column exactly when it is outside the span of the columns already retained.

At every scan position the retained columns are independent, and their span equals the span of all columns scanned so far. Indeed, a rejected column was already in that span, and an accepted column enlarges it by exactly one dimension. At the end the retained span has dimension five because \(H\) has rank five. Thus exactly five distinct columns have been retained, at indices \(\kappa_0<\cdots<\kappa_4\).

Let \(E\) be their five-by-five column matrix, and set \(Z=E^{-1}H\), \(B=AE\), as in the base construction. Besides all the base identities, these factors satisfy

\[
 Z_{d,t}=0\qquad\text{whenever }t<\kappa_d.
\]

To prove this, fix \(t<\kappa_d\). Before selecting column \(\kappa_d\), every scanned column, including \(H_t\), lies in the span of the first \(d\) retained columns. Its coordinates under \(E^{-1}\) therefore belong to \(\operatorname{span}\{e_0,\ldots,e_{d-1}\}\). In particular its coordinate \(d\) is zero. This argument includes \(d=0\): all columns before the first selected nonzero column have zero coordinates.

The old identity minor \(Z_{j,\kappa_d}=[j=d]\), strict increasing pivot indices and these leading zeros make \(Z\) a reduced row-echelon basis of its five-dimensional row space. The construction does not assert that the selected \(D\) columns are independent; \(B=D_{\kappa}\) can still have smaller rank.

The selected indices and normalized \(Z\) are independent of which initial surjective syndrome matrix was chosen. If another matrix \(H'\) has the same kernel and full rank five, the quotient isomorphisms give \(H'=TH\) for an invertible five-by-five \(T\). Such a map preserves every prefix column span and dependence test, so the greedy indices agree. Their selected matrix is \(E'=TE\), and \((E')^{-1}H'=E^{-1}H\). This explains the remaining factor-coordinate symmetry eliminated by the normalization; uniqueness is not required for its satisfiability argument.

For the existing exactly-one selectors, add the binary clauses

\[
 \neg S_{d,s}\lor\neg Z_{d,t},\qquad
 d=0,\ldots,4,\quad 0\leq t<s\leq12.
\]

They express precisely the displayed leading-zero condition for the selected \(s=\kappa_d\). There are \(5\binom{13}{2}=390\) clauses, no fresh variables and 780 signed literals. Combined with the base output-kernel and strict-selector packet, the total new allocation is 960 variables, 3,842 clauses and 9,964 signed literals.

Every actual formula assignment with the base requirements has a simultaneous extension by choosing this greedy \(H\)-column normalization and rebuilding only the old factors, selectors and their dependent states, along with the base packet's new products and parity chains. All formula primaries, pre-Hankel support and sorting states and first actual quotient XOR states remain fixed. The greedy construction satisfies both the old selected-column coordinate clauses and all base output-kernel constraints. It also satisfies these new leading-zero clauses. Projection preserves the old clauses.

Thus certified use requires an existential reselection theorem retaining the pre-Hankel assignment, rather than a claim that an arbitrary old selected basis already had these zeros. Its literal audit must use the old five-by-thirteen \(Z\) and sixty-five selectors at the exact same factor-row indices, and enumerate all 390 ordered pairs \(t<s\).
