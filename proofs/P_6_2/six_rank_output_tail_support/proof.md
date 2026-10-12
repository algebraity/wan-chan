# Six active alternating-middle output parities in the tail

Status: complete analytic proof with eight saved actual six-by-six inverse certificates. Agent 3's formalization and exact gate checks remain required before use. This is a small subfamily of [quotient output support](../output_quotient_tail_support/proof.md), and uses no lower-sixteen premise.

In the actual ordinary binary sixteen-slot full polynomial formula, assume the approved three-evaluation shape. Let \(w_s\in F_2^{11}\) be the output at slot \(s\). The evaluations \(\eta_0(w)=w_0\), \(\eta_\infty(w)=w_{10}\), and \(\eta_1(w)=\sum_{k=0}^{10}w_k\) give the identity evaluation matrix on prefix slots zero, one and two, respectively; all three vanish on slots three through fifteen.

Define \(h(w)=w_3+w_5+w_7\), whose actual eleven-bit coefficient mask is 168. Choose

\[
e=h(w_0)\eta_0+h(w_1)\eta_\infty+h(w_2)\eta_1,
\qquad h'=h+e.
\]

Then \(h'(w_s)=0\) at the three prefix slots, whereas \(h'(w_s)=h(w_s)\) at every tail slot. This follows directly from the prefix identity and the zero tail evaluations; no relation between the independent first and second factor rows is needed.

For an eleven-bit output covector \(q\), its actual contraction is the six-by-six matrix \(H_q(i,j)=q_{i+j}\), with integer degree addition. The exact full coefficient equations give

\[
H_{h'}=\sum_{s=3}^{15}h(w_s)u_sv_s^T.
\]

The possible actual masks of \(h'\), in the fixed evaluation-span order, are

\[
168,1879,1192,855,169,1878,1193,854.
\]

For all eight masks, [certificate.json](certificate.json) gives literal six-by-six inverse rows, and the native [verifier](verify.py) checks both inverse products against the identity using the actual entries \(q_{i+j}\). These checks prove every \(H_q\) has rank six. Hence \(H_{h'}\) has rank six regardless of the prefix-dependent choice of \(e\).

Each active tail summand has rank at most one: its column image lies in the span of \(u_s\). The full matrix's column image lies in the span of the active \(u_s\), of dimension at most their number. Consequently

\[
\boxed{\#\{s\in\{3,\ldots,15\}:(w_s)_3+(w_s)_5+(w_s)_7=1\}\geq6.}
\]

The input vectors may be zero, repeated or independent between the two slots; the argument remains valid. The outputs need not be assumed nonzero, and there is no premise that rank sixteen is minimal. Correctness uses only the complete ordinary coefficient equations, the approved evaluation shape, and eight literal field inverse identities. No literature claim or rank-finding program supplies a premise.

For each tail slot, allocate two fresh Boolean auxiliaries \(a_s,z_s\) and impose exact XOR gates

\[
a_s=(w_s)_3\mathbin{\mathrm{xor}}(w_s)_5,\qquad
z_s=a_s\mathbin{\mathrm{xor}}(w_s)_7.
\]

Each gate is the four-clause exact XOR relation. The saved primary output bits therefore satisfy \(z_s=h(w_s)\), under the standard Boolean-to-\(F_2\) map. Add one positive clause \(\bigvee_{s\in A}z_s\) for each eight-element subset \(A\) of the thirteen tail slots. A support of at most five leaves at least eight zeros and falsifies one such clause. A support of at least six leaves at most seven zeros and satisfies them all.

This packet has 26 fresh variables, 104 ternary XOR clauses and \(\binom{13}{8}=1,287\) eight-literal cardinality clauses: 1,391 clauses and 10,608 signed literals. Retain every earlier primary and auxiliary value; choose only these new XOR states from the old primary outputs. The displayed theorem makes all new cardinality clauses true. Projection recovers the old assignment. Root must audit the exact fresh indices, primary coordinate convention, clauses and packet counts; Agent 3 must close the inverse certificates, generic contraction proof and same-old-assignment extension before solver application.
