# Three hundred forty-two prefix-dependent output support bounds

Status: complete analytic necessity proof, explicit finite lower-minor certificate and simultaneous Boolean extension specification. Formal verification and literal binding are required for certified use. The result gives necessary conditions for arbitrary exact shaped formulas, with no fixed output profile or global rank claim.

Consider an exact sixteen-slot ordinary formula for the full binary polynomial product in the [three-evaluation shape](../three_evaluation_product_normalization/proof.md). Let \(w_0,w_1,w_2\in F_2^{11}\) be its prefix outputs and let \(x_s\in F_2^8\), \(s=0,\ldots,12\), consist of tail output coordinates \(1,\ldots,8\). For each actual nonzero eight-coordinate mask \(q\), define

\[
W(q)=\#\{s:q\cdot x_s=1\},\qquad
a_j(q)=\sum_{i=0}^{7}q_i(w_j)_{i+1}\in F_2,
\quad j=0,1,2.
\]

The [certificate](certificate.json) lists 342 records \((j,v,q,R)\), with \(j\in\{0,1,2\}\), \(v\in F_2\), \(q\ne0\), and \(3\leq R\leq6\). The asserted necessary implication for each literal record is

\[
\boxed{a_j(q)=v\ \Longrightarrow\ W(q)\geq R.}
\]

The listed \(R\) values are each one larger than the corresponding unchanged unconditional bound in the [original quotient certificate](../output_quotient_tail_support/certificate.json). Its source hash is authenticated for exact table correspondence. The correctness of each new lower bound follows from its own actual inverse minors and does not rely on a native rank calculation or an assertion that the list contains every possible strengthening.

## Exact contraction and certified lower rank

Extend \(q\) to the actual eleven-coordinate covector \(\widetilde q\), with coefficients supported on output degrees \(1,\ldots,8\). Its literal mask is \(q\ll1\). Put \(a=a_0(q)\), \(b=a_1(q)\), \(c=a_2(q)\). Using the actual evaluation covectors \(\eta_0=e_0\), \(\eta_\infty=e_{10}\), \(\eta_1=\mathbf1\), form

\[
p=\widetilde q+a\eta_0+b\eta_\infty+c\eta_1.
\]

The three prefix output evaluations are the identity, so \(p(w_j)=0\) for all three prefixes. Tail outputs are annihilated by every \(\eta\), so \(p(w_{s+3})=q\cdot x_s\). Contracting the actual coefficient equations gives

\[
M(p)_{i,k}=p_{i+k}
=\sum_{s=0}^{12}(q\cdot x_s)u_{s+3}(i)v_{s+3}(k),
\quad 0\leq i,k<6.
\]

Thus \(\operatorname{rank}M(p)\leq W(q)\), because the sum has at most \(W(q)\) nonzero rank-one terms.

Fix a saved record \((j,v,q,R)\) and assume \(a_j(q)=v\). Encode the three actual prefix evaluation bits by \(t=a+2b+4c\). There are exactly four \(t\in\{0,\ldots,7\}\) satisfying its fixed bit condition. The certificate lists all four in increasing order. Its actual contraction mask for each is

\[
(q\ll1)\mathbin{\mathrm{xor}}a
\mathbin{\mathrm{xor}}(b\ll10)
\mathbin{\mathrm{xor}}(c\cdot2047).
\]

For each of these four cases it gives distinct actual input row and column coordinates for an \(R\)-by-\(R\) submatrix, that submatrix's literal rows, and a literal inverse. Reconstruction from \(p_{i+k}\) gives the saved matrix, and multiplication in both orders gives the identity over the actual binary field. Consequently the submatrix has rank \(R\); restriction to a submatrix cannot increase rank, so \(\operatorname{rank}M(p)\geq R\). Comparison with the contraction upper bound proves \(W(q)\geq R\).

This establishes every displayed implication uniformly. The certificate contains 1,368 actual minors, with 33,804 reconstructed matrix entries and 67,608 two-order inverse-product entries. [verify.py](verify.py) checks these saved identities directly, importing no generator, inversion routine or matrix-rank routine. [generate.py](generate.py) supplies deterministic reproduction of the literal certificate; its selection computations are not a correctness premise.

For each prefix row the list has 114 conditions. Their lower-bound distribution is five conditions with \(R=3\), eighteen with \(R=4\), seventy-two with \(R=5\), and nineteen with \(R=6\). Both bit values are permitted as conditional scopes, and the number associated with either bit value can differ by prefix row. The record ordering is by \((j,v,q)\), with no duplicates.

## Prefix parity DAG and guarded support clauses

The main formula already has the 24 primary bits \((w_j)_{i+1}\), \(j<3\), \(i<8\). For each prefix row, define all nonzero-mask parity values recursively, using the same least-set-bit recursion as the verified tail output DAG. For a singleton mask, reuse its actual prefix primary bit. For a nonsingleton \(q\), let \(b\) be its least nonzero bit and add one XOR state

\[
g_{j,q}=g_{j,q\mathbin{\mathrm{xor}}b}
\mathbin{\mathrm{xor}}(w_j)_{1+\operatorname{bitindex}(b)}.
\]

The mask on the right is strictly smaller, so this is an acyclic construction. Induction on the integer mask proves \(g_{j,q}=a_j(q)\). Use the standard four-clause, twelve-literal XOR encoding stated in the [three-covector conditional proof](../prefix_conditional_output_support/proof.md). There are 247 nonsingleton masks for each of three prefix rows, giving 741 fresh states, 2,964 clauses and 8,892 signed literals. The singleton flags create no new states.

Retain every old tail flag \(f_{s,q}\) from the full quotient-output DAG. Its already established meaning is \(q\cdot x_s\). For a record \((j,v,q,R)\), let its guard literal be \(g_{j,q}\) when \(v=0\), and \(\neg g_{j,q}\) when \(v=1\). The guard is true exactly when the premise \(a_j(q)=v\) is false. For every actual tail subset \(A\) of size \(14-R\), add

\[
\operatorname{guard}(j,v,q)\ \lor\ \bigvee_{s\in A}f_{s,q}.
\]

When the premise is false, the guard satisfies the clause. When it is true, the proved bound gives at least \(R\) true tail flags, so at most \(13-R\) flags are false. A set of size \(14-R\) cannot consist only of those false flags. This proves every added clause. Conversely, if the premise is true and fewer than \(R\) flags are true, the false flags contain such a subset, which violates its clause. The scope therefore implements precisely the listed conditional bound.

For one prefix row, its cardinal clauses number

\[
5\binom{13}{11}+18\binom{13}{10}
+72\binom{13}{9}+19\binom{13}{8}=81471.
\]

Their signed literals number 796,185. Across all three rows, the guarded scopes give 244,413 clauses and 2,388,555 signed literals. Including the new parity gates, the simultaneous main-assignment extension has allocation

\[
\boxed{741\text{ fresh variables},\quad247377\text{ clauses},
\quad2397447\text{ signed literals}.}
\]

These counts use every saved record as a separate scope; they do not deduplicate against earlier packets. All thirteen flags in a cardinal scope are actual tail slots. None are prefix flags.

Given any satisfying old assignment representing an exact shaped formula, preserve all old primaries, factors, selectors and auxiliary states. Assign only these 741 new states their actual prefix dot products. The XOR identities and the generic necessity argument prove every new clause. Projection drops the new states while preserving every old clause and primary value. This is a same-assignment extension and requires no formula normalization, sorting change or factor reselection.

## Standalone coupled output profile

The same predicates define a stronger necessary output-profile problem without input factors. In addition to the thirteen existing tail rows, introduce three eight-bit prefix rows, their 741 parity states, and the same listed guarded scopes. The prefix rows may initially be arbitrary. The original tail parity, support and any common row sorting conditions retain their meanings. Thus the new standalone allocation has 24 free prefix variables in addition to the 741 parity states; the mathematical implication from a formula uses the actual first three prefix outputs' coordinates \(1,\ldots,8\).

A satisfying model of this problem is still only a necessary output profile. The inverse implication to a polynomial-product formula is not asserted. An UNSAT result can be used for a rank consequence only after the exact formula projection, normalization reachability, emitted-variable mapping and refutation verification have all been checked.

The formal data bridge must authenticate every literal conditional record, decode \(t\) into the actual three field bits, check all four actual inverse minors, recover the actual prefix and tail dot products, and apply the exact coefficient contraction. Its emitter audit must use precisely the saved \((j,v,q,R)\) ordering, correct guard polarity, least-set-bit parity indices and all guarded subset scopes. Every result here follows from the explicit lower-minor identities; no exhaustive claim about native rank profiles is required.
