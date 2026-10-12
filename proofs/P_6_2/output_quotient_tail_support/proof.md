# Output-covector support on the thirteen normalized tail slots

Status: complete analytic proof with saved actual-coordinate minor certificates and native checking. The generic argument and finite data require kernel verification for certified use. No outside rank bound, lower-sixteen theorem, symmetry of the two factor lists, or distinctness assumption is used.

Let an exact ordinary sixteen-slot formula for full multiplication of degree-less-than-six binary polynomials have the [three-evaluation shape](../three_evaluation_product_normalization/proof.md). Write its independent first and second factor vectors as \(u_s,v_s\in\mathbb F_2^6\) and output vectors as \(w_s\in\mathbb F_2^{11}\). The first three factors are the three selected evaluation products. Define actual output covectors

\[
\eta_0(w)=w_0,\qquad \eta_\infty(w)=w_{10},\qquad
\eta_1(w)=\sum_{k=0}^{10}w_k.
\]

Their evaluations on the three prefix outputs are the identity matrix, in the order \(0,\infty,1\); every tail output satisfies all three evaluations equal to zero. Let \(E=\operatorname{span}\{\eta_0,\eta_\infty,\eta_1\}\). These covectors are independent: the middle coordinate of a linear combination detects the coefficient of \(\eta_1\), after which coordinates zero and ten detect the other two. Hence \(E\) has exactly eight elements. In actual eleven-bit masks their values are

\[
0,2047,1024,1023,1,2046,1025,1022.
\]

Choose quotient representatives \(h_m\), for \(m=0,\ldots,255\), with actual output mask \(2m\): bit \(j\) of \(m\), for \(j=0,\ldots,7\), is actual coefficient \(h_{j+1}\); actual coefficients zero, nine and ten vanish. Every coset modulo \(E\) has exactly one such representative. To see existence, first use \(\eta_1\) to eliminate coordinate nine, then use \(\eta_0\) and \(\eta_\infty\) to eliminate coordinates zero and ten. For uniqueness, a member of \(E\) with all three of those coordinates zero has zero \(\eta_1\) coefficient by coordinate nine, followed by zero endpoint coefficients. On a tail output, \(h_m(w_s)=\sum_{j=0}^{7}m_j(w_s)_{j+1}\). Its missing ninth middle coordinate is determined by the zero full evaluation; no evaluation of the independent input factors enters this definition.

For any output covector \(h\), define the actual six-by-six contracted matrix

\[
H_h(i,j)=h_{i+j},\qquad 0\leq i,j\leq5.
\]

This uses all eleven output coordinates, with integer addition of input degrees. Contracting the exact coefficient equalities gives

\[
H_h=\sum_{s=0}^{15}h(w_s)\,u_s v_s^T.
\]

Each active summand has matrix rank at most one, so the rank of \(H_h\) is at most the number of slots with \(h(w_s)\ne0\). Explicitly, the column image of the sum is contained in the span of the active \(u_s\), whose dimension is at most their number; no nonzero or distinctness condition on these vectors is needed.

Fix a representative \(h=h_m\). Set

\[
e=h(w_0)\eta_0+h(w_1)\eta_\infty+h(w_2)\eta_1\in E,
\qquad h'=h+e.
\]

For each prefix slot \(t=0,1,2\), the identity evaluation matrix gives \(h'(w_t)=h(w_t)+h(w_t)=0\). For every tail slot, all three evaluation covectors vanish, so \(h'(w_s)=h(w_s)\). Therefore the formula for \(H_{h'}\) has only the tail summands active, and

\[
\#\{s\in\{3,\ldots,15\}:h_m(w_s)=1\}\ \geq\ \operatorname{rank}H_{h'}.
\]

The saved [certificate](certificate.json) supplies a positive integer \(L_m\) for every nonzero \(m\), and, for each of the eight members \(h_m+e\), an actual \(L_m\)-by-\(L_m\) invertible minor of its Hankel matrix. Its row and column indices are genuine input-coordinate indices zero through five. The stored matrix rows are checked against the actual values \((h_m+e)_{i+j}\); the stored inverse is checked in both orders over \(\mathbb F_2\). This proves \(\operatorname{rank}H_{h_m+e}\geq L_m\) for every \(e\in E\), including the member chosen from the formula's prefix outputs. It follows that

\[
\boxed{\#\{s=3,\ldots,15:h_m(w_s)=1\}\geq L_m.}
\]

This does not require choosing or storing the prefix-dependent \(e\) in the solver. All eight possibilities have independently certified actual minors. Correctness uses the minor lower bounds only, rather than a native rank-finding algorithm or a claim that the listed lower bound is the exact minimum of those eight ranks. The declared lower-bound distribution for the 255 words is six words with bound two, twenty with bound three, eighty-one with bound four, one hundred forty-seven with bound five and one with bound six.

For a compact Boolean extension, retain the actual old primary output coordinates. At each of the thirteen tail slots, reuse the eight singleton evaluations as the old primary bits for actual coordinates one through eight. In increasing mask order, for every nonsingleton \(m\), remove its least set bit \(b\), set \(q=m-2^b\), and allocate one fresh Boolean \(z_{s,m}\) satisfying \(z_{s,m}=z_{s,q}\mathbin{\mathrm{xor}}(w_s)_{b+1}\). A singleton \(q\) denotes its primary bit. This is a directed acyclic construction because \(0<q<m\). Exact XOR clauses prove by induction that each auxiliary equals the actual field evaluation \(h_m(w_s)\). There are \(255-8=247\) nonsingleton masks per tail slot, hence 3,211 fresh variables, 3,211 exact XOR gates and 12,844 XOR clauses.

For each \(m\), its tail support inequality is exactly the positive cardinality family containing one clause for every \((14-L_m)\)-element subset of the thirteen tail evaluations. If the support has at most \(L_m-1\), there are at least \(14-L_m\) zero evaluations, giving a false clause; conversely, a false such clause leaves at most \(L_m-1\) true evaluations. The five bound classes use subset sizes twelve, eleven, ten, nine and eight respectively. Their cardinality clause counts are respectively 78, 1,560, 23,166, 105,105 and 1,287, totaling 131,196 cardinality clauses and 1,205,997 cardinality literals. With the exact parity DAG above, the packet totals 144,040 clauses, 3,211 fresh variables and 1,244,529 signed literals. The concrete emitter requires an independent audit of these counts and exact indices.

All old primary coordinates and all old baseline, normalization, sorting, and support auxiliaries are retained unchanged. Choose only the new output-evaluation auxiliaries by their actual parities. The displayed inequality makes every new positive clause true. Projection retains the previous joint assignment. Certified use requires independent fresh-index and literal calibration together with verified connections between the actual certificate, quotient construction, support proof and exact Boolean extension.
