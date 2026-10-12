# A rank-five factorization of the thirteen tail wedge columns

Status: complete analytic proof of a necessary field constraint and its same-old-baseline Boolean extension. The linear-algebra formalization, gate proof and literal audit remain required for certified use. No lower-sixteen premise or equality of independent tail input factors is assumed.

Consider an exact ordinary sixteen-slot formula for full multiplication \(F_2[x]_{<6}\times F_2[x]_{<6}\to F_2[x]_{<11}\). Write its independent input factor rows \(u_s,v_s\in F_2^6\) and output columns \(w_s\in F_2^{11}\). Assume the approved [three-evaluation shape](../three_evaluation_product_normalization/proof.md): the prefix slots zero, one and two have equal first and second factors for evaluations at zero, infinity and one; their outputs have the identity evaluation matrix for \(\eta_0(w)=w_0\), \(\eta_\infty(w)=w_{10}\), \(\eta_1(w)=\sum_kw_k\). The thirteen tail outputs have all three evaluations zero. A permutation of complete tail triples, including the earlier first-slot sorting, preserves these facts.

## The tail outputs span an eight-dimensional space

The full target's output span has dimension eleven. Indeed, for every output coordinate \(k=0,\ldots,10\), choose actual input indices \(i,j\in\{0,\ldots,5\}\) with \(i+j=k\): use \(i=0,j=k\) if \(k\leq5\), and \(i=5,j=k-5\) otherwise. Their target coefficient vector is the actual standard output basis vector \(e_k\). The exact coefficient equations therefore give

\[
e_k=\sum_{s=0}^{15}(u_s)_i(v_s)_j w_s.
\]

Consequently the sixteen output columns span all of \(F_2^{11}\). This proves the claim directly for the full degree-ten output tensor, without a truncated product or a rank bound from the literature.

Let \(K=\ker\eta_0\cap\ker\eta_\infty\cap\ker\eta_1\). The three covectors are independent: their middle-coordinate coefficient detects that of \(\eta_1\), then the two endpoint coefficients detect those of \(\eta_0\) and \(\eta_\infty\). Hence \(\dim K=11-3=8\). Every tail column belongs to \(K\).

Conversely, express any \(y\in K\) as \(y=\sum_{t=0}^2\alpha_tw_t+\sum_{s=3}^{15}\beta_sw_s\), using the proved full output span. Applying \(\eta_0,\eta_\infty,\eta_1\) gives \((\alpha_0,\alpha_1,\alpha_2)=(0,0,0)\), because the prefix evaluation matrix is the identity and the tail evaluations vanish. Thus \(y\) is in the span of the tail columns. They span exactly \(K\).

Write \(C\) for the actual eleven-by-thirteen tail output matrix, with column indexed by \(s\in\{3,\ldots,15\}\). The preceding argument proves \(\operatorname{rank}C=8\), hence \(\operatorname{rank}C^T=8\). Individual columns may be zero or repeated; no assumption about their multiplicities was used.

## Symmetry forces the wedge rank at most five

Index the fifteen unordered input-coordinate pairs by \(0\leq i<j\leq5\), in increasing \(i\) and then increasing \(j\). Define the actual fifteen-by-thirteen matrix

\[
A_{(i,j),s}=(u_s)_i(v_s)_j+(u_s)_j(v_s)_i.
\]

These are exterior-product coefficients over characteristic two; the displayed actual field expression is the definition used for correctness. For any output degree \(k\), symmetry of the actual coefficient tensor gives

\[
\sum_{s=0}^{15}\big((u_s)_i(v_s)_j+(u_s)_j(v_s)_i\big)(w_s)_k
=[i+j=k]+[j+i=k]=0.
\]

Each prefix factor pair is equal, so its displayed coefficient is twice \((u_s)_i(u_s)_j\), also zero in \(F_2\). Removing precisely the three prefix terms therefore gives \(AC^T=0\). Thus the eight-dimensional image of \(C^T:F_2^{11}\to F_2^{13}\) is contained in \(\ker A\), so the rank-nullity theorem yields

\[
\boxed{\operatorname{rank}A\leq13-8=5.}
\]

There is no assumption that a tail wedge coefficient is zero, or that tail input factors agree. Symmetry was used only through the actual target coefficient equalities, which remain valid for arbitrary ordinary bilinear factor pairs.

It follows that there exist matrices \(B\in F_2^{15\times5}\) and \(Z\in F_2^{5\times13}\) with \(A=BZ\). To construct them, take any basis of the column span of \(A\), of size \(t\leq5\), use its vectors as the first \(t\) columns of \(B\), and pad the other columns with zeros. Put the unique coordinates of each actual column of \(A\) in that basis into the first \(t\) entries of its column of \(Z\), and pad the other entries with zeros. This proves the required existential factorization, including ranks zero through five. No nonzero, full-rank or canonicality conditions are imposed on \(B\) or \(Z\).

## Extend the old baseline with exact factor gates

The unchanged binary baseline has an existing exact pair-AND atom \(P_{s,i,j}\) for each actual product \((u_s)_i(v_s)_j\), at DIMACS identifier

\[
369+36s+6i+j.
\]

This uses the approved primary-factor convention and the unchanged baseline atom allocation. Its exact AND gate forces \(P_{s,i,j}\) in every old satisfying assignment; the argument must use these existing atoms rather than assume a separate canonical assignment has been reconstructed. The two old atoms for a wedge entry are \(P_{s,i,j}\) and \(P_{s,j,i}\), with \(s=3,\ldots,15\) and \(i<j\).

Allocate the 75 entries of \(B\) and 65 entries of \(Z\) as 140 unconstrained fresh Boolean factor bits. For each of the 195 wedge positions and each \(d=0,\ldots,4\), allocate a fresh exact AND atom \(T_d=B_{(i,j),d}\land Z_{d,s}\), making 975 fresh AND states and 2,925 clauses. At each wedge position allocate five exact XOR states:

\[
\begin{aligned}
q_1&=P_{s,i,j}\mathbin{\mathrm{xor}}P_{s,j,i},\\
q_2&=q_1\mathbin{\mathrm{xor}}T_0,\\
q_3&=q_2\mathbin{\mathrm{xor}}T_1,\\
q_4&=q_3\mathbin{\mathrm{xor}}T_2,\\
q_5&=q_4\mathbin{\mathrm{xor}}T_3.
\end{aligned}
\]

Finally require \(q_5=T_4\) through the two clauses \((\neg q_5\lor T_4)\) and \((q_5\lor\neg T_4)\). The exact gates and this equality are equivalent, under the actual Boolean-to-\(F_2\) map, to

\[
P_{s,i,j}+P_{s,j,i}=\sum_{d=0}^{4}B_{(i,j),d}Z_{d,s},
\]

which is the corresponding entry of \(A=BZ\). There are 975 new XOR states, 3,900 ternary XOR clauses and 390 binary final-equality clauses. The whole packet therefore has 2,090 fresh variables and 7,215 clauses. With each AND gate's one ternary and two binary clauses, its signed literal count is \(975\cdot7+3,900\cdot3+390\cdot2=19,305\).

For every old normalized exact baseline assignment, retain all old primary and auxiliary values, choose \(B,Z\) from the proved rank factorization, and choose each new AND and XOR state from those actual bits. The existing pair-AND atoms already have the correct field values. Every new gate and final equality therefore holds. This preserves the same old assignment, including any earlier sorting, parity and support states, and constructs only the fresh extension. Projecting any extended assignment recovers the old one. Certified use requires an exact emitter audit binding the fifteen pair order, thirteen actual tail positions, 140 factor coordinates, 975 products, five XOR stages and both final signed clauses to these semantics, together with formal verification of the joint extension and actual baseline-pair atom interface.
