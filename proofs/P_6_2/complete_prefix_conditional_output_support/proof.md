# Complete actual prefix-dependent contraction support

Status: complete analytic necessity proof with all 2,040 actual adjusted-covector lower-minor certificates and a Boolean extension specification. Formal verification and exact literal binding are required for certified use. No finite syndrome census, native rank routine or rank-sixteen minimality theorem is a premise.

Let an exact sixteen-slot formula for the full binary polynomial product have the approved [three-evaluation shape](../three_evaluation_product_normalization/proof.md). Write its prefix outputs as \(w_0,w_1,w_2\), and its actual eight-coordinate tail output rows as \(x_s\), using coordinates \(1,\ldots,8\) of \(w_{s+3}\). For every nonzero actual eight-coordinate covector mask \(q\), put

\[
a_j(q)=\sum_{i=0}^{7}q_i(w_j)_{i+1},\qquad
W(q)=\#\{s:q\cdot x_s=1\}.
\]

For every \(t\in\{0,\ldots,7\}\), let \(t_0,t_1,t_2\) be its three actual binary bits. The [certificate](certificate.json) gives a literal lower value \(R(q,t)\) and an actual invertible minor for the contraction covector

\[
p(q,t)=J(q)+t_0\eta_0+t_1\eta_\infty+t_2\eta_1,
\]

where \(J\) inserts the eight coordinates in actual output positions \(1,\ldots,8\), \(\eta_0=e_0\), \(\eta_\infty=e_{10}\), and \(\eta_1=\mathbf1\). The uniform necessary condition is

\[
\boxed{\bigl(a_0(q),a_1(q),a_2(q)\bigr)
=(t_0,t_1,t_2)\ \Longrightarrow\ W(q)\geq R(q,t).}
\]

The records are ordered by \(q=1,\ldots,255\), then \(t=0,\ldots,7\); every pair occurs exactly once. The actual eleven-bit covector mask is

\[
(q\ll1)\mathbin{\mathrm{xor}}t_0
\mathbin{\mathrm{xor}}(t_1\ll10)
\mathbin{\mathrm{xor}}(t_2\cdot2047).
\]

These 2,040 masks are exactly the actual covectors outside the eight-element evaluation span \(\operatorname{span}\{\eta_0,\eta_\infty,\eta_1\}\). Indeed, projection \(\pi(p)_i=p_{i+1}+p_9\) recovers \(q\). The covector domain is complete; completeness or maximality of the saved lower values is not a correctness premise.

## Actual inverse minors prove the lower ranks

Each record lists \(R\) distinct actual input rows and \(R\) distinct actual input columns, an \(R\)-by-\(R\) matrix, and its inverse. The matrix entries reconstruct exactly as

\[
M(p(q,t))_{i,j}=p(q,t)_{i+j},\qquad0\leq i,j<6,
\]

restricted to those listed rows and columns. Its displayed inverse multiplies to the identity in both orders over the actual field \(F_2\). Therefore this minor has rank \(R\), and the ambient actual Hankel contraction has rank at least \(R\). Every saved value lies between two and six.

The certificate's lower-value distribution is nine records with \(R=2\), forty-seven with \(R=3\), 192 with \(R=4\), 768 with \(R=5\), and 1,024 with \(R=6\). [verify.py](verify.py) checks the complete domain, all actual coordinate entries and both inverse orders, using no inversion or rank-selection routine. It checks 59,595 reconstructed minor entries and 119,190 inverse-product field entries. [generate.py](generate.py) reproduces the literal lower-minor certificate; its discovery computations are not verification premises, and no matrix-rank upper bound is asserted by the data.

## The actual prefix determines the applicable record

Fix \(q\) and suppose its three actual prefix dot products are the three bits of \(t\). The identity output-evaluation shape gives \(p(q,t)(w_j)=0\) on all three prefix columns. Every tail output belongs to the common evaluation kernel, so

\[
p(q,t)(w_{s+3})=q\cdot x_s.
\]

Contracting the exact full tensor coefficient equations then gives

\[
M(p(q,t))_{i,j}
=\sum_{s=0}^{12}(q\cdot x_s)u_{s+3}(i)v_{s+3}(j).
\]

The right side has at most \(W(q)\) nonzero rank-one terms, so its matrix rank is at most \(W(q)\). The actual inverse minor gives rank at least \(R(q,t)\). Comparison proves the boxed implication.

This theorem keeps all three actual prefix evaluation bits. Its selected-record support requirement is stronger than the unconditional minimum over the evaluation coset, and can be stronger than the [342 one-prefix-bit conditions](../all_prefix_conditional_output_support/proof.md). Those one-bit conditions are valid smaller necessary relaxations; they are not an asserted replacement for the complete selected-record constraints.

## Boolean clauses and simultaneous extension

Use the existing actual tail flags \(f_{s,q}=q\cdot x_s\). Define the three complete prefix parity DAGs on the actual prefix primary coordinates as in the linked one-bit theorem. Their singleton flags reuse primary bits, and their 247 nonsingleton states per row use the canonical least-set-bit XOR recurrence. Assign the resulting \(g_{j,q}\) the actual value \(a_j(q)\). This uses 741 states, 2,964 XOR clauses and 8,892 signed literals when these DAGs have not already been allocated.

For each literal record \((q,t,R)\) and every subset \(A\subseteq\{0,\ldots,12\}\) of size \(14-R\), add

\[
\ell_0(q,t)\lor\ell_1(q,t)\lor\ell_2(q,t)
\lor\bigvee_{s\in A}f_{s,q},
\]

where \(\ell_j(q,t)=g_{j,q}\) when \(t_j=0\), and \(\ell_j(q,t)=\neg g_{j,q}\) when \(t_j=1\). Each guard literal is false exactly when its actual prefix bit matches the record's bit. If any bit differs, its guard satisfies the clause. If all bits match, the proved bound gives at least \(R\) true tail flags and at most \(13-R\) false flags. A subset of size \(14-R\) cannot consist only of false flags. Every clause therefore holds.

Conversely, if all three bits match and fewer than \(R\) flags are true, the false tail flags contain a subset of that size, which makes the corresponding clause false. Thus the complete scope expresses precisely the selected-record conditional bound. All its subset positions are actual tail slots, and none are prefix slots.

The complete guarded-cardinality allocation has

\[
9\binom{13}{12}+47\binom{13}{11}+192\binom{13}{10}
+768\binom{13}{9}+1024\binom{13}{8}=1925703
\]

clauses. Each clause has \(17-R\) literals, including its three guards; the total is 21,853,143 signed literals. With newly allocated prefix DAGs, the extension totals

\[
\boxed{741\text{ fresh variables},\quad1928667\text{ clauses},
\quad21862035\text{ signed literals}.}
\]

If the prefix DAGs already exist with their checked meanings, the guarded scopes add no variables and their clause and literal counts are the cardinal totals alone. These specifications retain every literal record separately and do not deduplicate against weaker previously approved support clauses.

Given any exact shaped formula and satisfying old gate assignment, preserve all old primaries, factors, selectors, comparison states and tail parity states. Assign only any new prefix parity states their actual dot products. The gate identities and the uniform necessity theorem prove all new clauses. Projection drops any fresh states and preserves every previous clause. No normalization, coordinate permutation or factor reselection is needed by this extension.

## Necessary standalone projection

The standalone projection uses three arbitrary eight-coordinate prefix primary rows together with the thirteen actual tail rows. Apply a common permutation of complete tail triples to put their output masks in nondecreasing order, as in the [prefix-refined profile projection](../prefix_refined_output_profile_projection/proof.md). Prefix dot products remain fixed, and every tail support count is invariant, so all complete-record constraints survive the permutation. Tail and prefix parity states and sort states have their actual Boolean extensions.

Starting from the old sorted-plus-parity profile with 3,471 variables, 183,584 clauses and 1,363,005 literals, insert the 24 prefix primaries first and shift every old signed literal by 24 while retaining its sign. Append the 741 prefix parity states. If this construction uses the complete-record packet instead of the 342-condition relaxation, its total allocation is

\[
\boxed{128\text{ consecutive primary bits},\quad4236\text{ variables},
\quad2112251\text{ clauses},\quad23225040\text{ signed literals}.}
\]

These are \(3471+24+741\) variables, \(183584+2964+1925703\) clauses and \(1363005+8892+21853143\) literals. Additional weaker conditional packets would be counted separately if retained.

Every ordinary formula of length at most sixteen projects to a model of this necessary standalone problem. Its contradiction can therefore yield an ordinary lower bound only after the exact projection, all literal scopes and the refutation are verified. A satisfying standalone profile still supplies no actual input-product coefficient equations and has no asserted converse to a tensor formula.

The formal bridge must bind each literal actual covector and its inverse minor, derive the selected-prefix contraction equality, recover all actual field dot products, and match every guard polarity and old tail flag. The native finite checks authenticate lower minors and scopes only; no rank result or refutation status is asserted here.
