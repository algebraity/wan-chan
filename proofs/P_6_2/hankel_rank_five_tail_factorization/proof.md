# A rank-five factorization in the full Hankel quotient

Status: complete analytic proof of a necessary field constraint and an exact Boolean extension; formal kernel verification and a literal allocation audit are required for certified use. No rank-sixteen minimality premise or equality of independent tail input factors is assumed.

Consider an exact ordinary sixteen-slot formula for full multiplication \(F_2[x]_{<6}\times F_2[x]_{<6}\to F_2[x]_{<11}\). Write its independent first and second factor rows as \(u_s,v_s\in F_2^6\), and its output columns as \(w_s\in F_2^{11}\). Assume the [three-evaluation shape](../three_evaluation_product_normalization/proof.md). At prefix slots zero, one and two the two factor rows are respectively the actual vectors \(e_0,e_5,\mathbf1\). The three output evaluations \(\eta_0(w)=w_0\), \(\eta_\infty(w)=w_{10}\), \(\eta_1(w)=\sum_kw_k\) give the identity matrix on these three prefix outputs. All three evaluations vanish on every tail output at slots three through fifteen.

## The full output span and its eight-dimensional tail

Every actual standard output basis vector \(e_k\), for \(0\leq k\leq10\), is a target coefficient vector: choose \((i,j)=(0,k)\) for \(k\leq5\) and \((i,j)=(5,k-5)\) otherwise. The exact coefficient equations give

\[
e_k=\sum_{s=0}^{15}(u_s)_i(v_s)_j w_s.
\]

Thus the sixteen columns \(w_s\) span all of \(F_2^{11}\). Define \(K=\ker\eta_0\cap\ker\eta_\infty\cap\ker\eta_1\). The three covectors are independent: a middle coordinate of their linear combination detects the coefficient of \(\eta_1\), and the endpoint coordinates then detect the other two. Consequently \(\dim K=8\).

Every tail column belongs to \(K\). Conversely, express an arbitrary \(y\in K\) as a combination of all sixteen output columns. Applying the three evaluations shows its three prefix coefficients are zero, using the prefix identity matrix and the vanishing tail evaluations. Hence every \(y\in K\) is a combination of the thirteen tail columns. Write \(C\) for their actual eleven-by-thirteen column matrix. They span exactly \(K\), so \(\operatorname{rank}C=\operatorname{rank}C^T=8\). This does not require individual output columns to be nonzero or distinct.

## Twenty-five equal-degree differences

For \(k=0,\ldots,10\), define the actual base input pair

\[
\operatorname{base}(k)=
\begin{cases}
(0,k),&k\leq5,\\
(5,k-5),&k\geq6.
\end{cases}
\]

Both coordinates are in zero through five and their integer sum equals \(k\). These eleven bases are distinct. The twenty-five nonbase input pairs are precisely \((i,j)\) with \(i=1,2,3,4\) and \(j=0,\ldots,5\), followed by \((5,0)\). Use that order for the quotient rows.

For a six-by-six matrix \(M\), define a twenty-five-coordinate linear map

\[
Q(M)_{(i,j)}=M_{i,j}+M_{a,b},\qquad (a,b)=\operatorname{base}(i+j).
\]

Its kernel is exactly the space of actual Hankel matrices, whose entries are constant on each integer-sum anti-diagonal. Indeed, \(Q(M)=0\) says every nonbase entry equals its own degree's base entry. The eleven base entries are unconstrained, so this kernel has dimension eleven and the quotient dimension is \(36-11=25\). The map's definition retains independent first and second input coordinates; it does not assume that \(M\) is symmetric.

Let \(D\) be the actual twenty-five-by-thirteen matrix with columns

\[
D_{(i,j),s}=Q(u_sv_s^T)_{(i,j)}
=(u_s)_i(v_s)_j+(u_s)_a(v_s)_b,
\quad s=3,\ldots,15.
\]

For any output degree \(\ell\), the actual coefficient equations at \((i,j)\) and at \((a,b)\) have the same target value because their degrees agree. Their sum is zero in \(F_2\), giving

\[
\sum_{s=0}^{15}\big((u_s)_i(v_s)_j+(u_s)_a(v_s)_b\big)(w_s)_\ell
=[i+j=\ell]+[a+b=\ell]=0.
\]

Each selected prefix product is itself Hankel. The product \(e_0e_0^T\) has a single nonzero degree-zero entry, \(e_5e_5^T\) has a single nonzero degree-ten entry, and \(\mathbf1\mathbf1^T\) has every entry equal to one. Thus its equal-degree differences vanish, so exactly the three prefix terms disappear from the preceding equation. It follows that

\[
DC^T=0.
\]

The eight-dimensional image of \(C^T:F_2^{11}\to F_2^{13}\) is contained in the kernel of \(D\). Rank-nullity therefore gives

\[
\boxed{\operatorname{rank}D\leq13-8=5.}
\]

This includes the [fifteen wedge relations](../wedge_rank_five_tail_factorization/proof.md): the difference of transposed entries is the sum of their two equal-degree differences, taking a base difference to be zero. The wedge-row matrix is a linear image of \(D\), whereas \(D\) also records the remaining same-degree relations. The present proof uses the full twenty-five-dimensional quotient.

Since \(\operatorname{rank}D\leq5\), there exist \(B\in F_2^{25\times5}\) and \(Z\in F_2^{5\times13}\) with \(D=BZ\). Choose a basis of the column span of \(D\), of size \(t\leq5\); place its vectors in the first \(t\) columns of \(B\), and pad with zero columns. The coordinates of each column of \(D\) in that basis supply the first \(t\) entries of its column of \(Z\), padded with zero entries. This constructs the factorization for every rank zero through five. The factor matrices have no imposed rank, nonzero or canonicality conditions.

## Exact extension using existing pair-product atoms

The unchanged baseline defines exact pair-AND atoms \(P_{s,i,j}=(u_s)_i(v_s)_j\) at DIMACS identifiers \(369+36s+6i+j\), for all sixteen slots and input-coordinate pairs. Every old satisfying assignment therefore fixes these atoms to their actual primary products. Retain their existing values.

Allocate the 125 bits of \(B\) and 65 bits of \(Z\) as 190 unconstrained fresh factor coordinates. For each of the 325 quotient entries and \(d=0,\ldots,4\), allocate a fresh exact AND atom \(T_d=B_{(i,j),d}\land Z_{d,s}\). This adds 1,625 product states and 4,875 AND clauses. For that same entry write \((a,b)=\operatorname{base}(i+j)\), and allocate five exact XOR states:

\[
\begin{aligned}
q_1&=P_{s,i,j}\mathbin{\mathrm{xor}}P_{s,a,b},\\
q_2&=q_1\mathbin{\mathrm{xor}}T_0,\\
q_3&=q_2\mathbin{\mathrm{xor}}T_1,\\
q_4&=q_3\mathbin{\mathrm{xor}}T_2,\\
q_5&=q_4\mathbin{\mathrm{xor}}T_3.
\end{aligned}
\]

Require \(q_5=T_4\) through the two clauses \((\neg q_5\lor T_4)\) and \((q_5\lor\neg T_4)\). The exact gates and this equality give precisely

\[
P_{s,i,j}+P_{s,a,b}=\sum_{d=0}^4B_{(i,j),d}Z_{d,s}
\]

under the actual Boolean-to-\(F_2\) map. These are exactly the entries of \(D=BZ\). There are 1,625 XOR states, 6,500 ternary XOR clauses and 650 binary final-equality clauses. In total the packet has 3,440 fresh variables and 12,025 clauses. Each AND gate has one ternary and two binary clauses, so the signed literal count is \(1,625\cdot7+6,500\cdot3+650\cdot2=32,175\).

Every old normalized exact assignment extends by choosing the proved \(B,Z\), choosing each new AND product, and choosing each new XOR prefix. No old primary or auxiliary changes. The existing pair atoms already give the actual quotient entries, so every new final equality is true. Earlier sorting, evaluation and support assignments are retained verbatim. Projection recovers the previous assignment. Certified use requires the actual twenty-five row order, degree-base pairs, thirteen tail slots, old pair atoms, factor coordinates, five-stage parity chains, final clauses and fresh-variable interval to agree with these definitions and the verified field theorem.
