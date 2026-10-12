# Prefix-dependent quotient output support

Status: complete analytic necessity proof and Boolean extension specification. Formal verification and the emitted-literal audit are required before certified use. This result applies to every exact sixteen-slot formula with the approved three-evaluation shape, without a fixed output profile or lower-sixteen premise.

Let \(x_s\in F_2^8\), for \(s=0,\ldots,12\), be the actual output coordinates \(1,\ldots,8\) of tail slot \(s+3\). Let \(y_k=(w_0)_k\) be coordinate \(k\) of the first prefix output. For an eight-coordinate covector \(q\), set

\[
W(q)=\#\{s:q\cdot x_s=1\},\qquad
a(q)=\sum_{j=0}^{7}q_j y_{j+1}\in F_2.
\]

The following conditional natural support bounds are necessary:

\[
\begin{array}{c|c}
q&a(q)=0\ \Longrightarrow\ W(q)\text{ is at least}\ \ \ \\
\hline
48&5\\
88&4\\
104&4
\end{array}
\]

Here \(q\) denotes its actual binary mask. In particular

\[
a(48)=y_5+y_6,\quad
a(88)=y_4+y_5+y_7,\quad
a(104)=y_4+y_6+y_7.
\]

To prove the bounds, extend \(q\) to the actual covector \(\widetilde q\) supported on output coordinates \(1,\ldots,8\). Write \(b=\widetilde q(w_1)\), \(c=\widetilde q(w_2)\). When \(a(q)=0\), the covector

\[
p=\widetilde q+b\eta_\infty+c\eta_1
\]

annihilates all three prefix outputs because their actual evaluation matrix is the identity. It has the same evaluation as \(\widetilde q\) on every tail output, since tails lie in the common evaluation kernel. The coefficient equations therefore reconstruct its actual Hankel contraction as

\[
M(p)_{i,j}=p_{i+j}
=\sum_{s=0}^{12}(q\cdot x_s)u_{s+3}(i)v_{s+3}(j).
\]

Its rank is at most \(W(q)\), as it is a sum of that many matrices of rank at most one. The six explicit actual-coordinate inverse minors in the [three-covector certificate](../output_profile_witness_tensor_obstruction/certificate.json) prove that every possible choice of \(b,c\in F_2\) gives rank at least five for \(q=48\), and at least four for \(q=88,104\). These minor identities are independent of the saved output profile: their inputs are only the actual contraction covector and the two possible third-prefix evaluation values; changing the highest-coefficient evaluation leaves each chosen minor unchanged. The [full contraction argument](../output_profile_witness_tensor_obstruction/proof.md) proves the same generic implication. Comparing the lower and upper ranks proves the displayed conditional bounds.

This retains information about the actual prefix output. The previously proved unconditional minimum-over-eight bounds for these masks are respectively four, three and three, so each displayed implication strengthens its corresponding necessary condition whenever \(a(q)=0\).

## A simultaneous extension on the existing Boolean assignment

Use the old actual tail flags \(f_{s,q}\), whose semantics is \(f_{s,q}=q\cdot x_s\), from the full quotient-output parity DAG. Keep all old formula primaries, factors, selectors, comparison states and parity states fixed. Add four Boolean XOR states in the following order:

\[
g_{48}=y_5\mathbin{\mathrm{xor}}y_6,\qquad
h=y_4\mathbin{\mathrm{xor}}y_7,\qquad
g_{88}=h\mathbin{\mathrm{xor}}y_5,\qquad
g_{104}=h\mathbin{\mathrm{xor}}y_6.
\]

All primary bits in these four equations are actual output bits of prefix slot zero. The resulting state \(g_q\) is precisely \(a(q)\). Give each equation the standard four-clause encoding of \(z=x\mathbin{\mathrm{xor}}y\):

\[
(\neg x\lor\neg y\lor\neg z),\quad
(x\lor y\lor\neg z),\quad
(x\lor\neg y\lor z),\quad
(\neg x\lor y\lor z).
\]

This introduces four variables and sixteen three-literal clauses. It assigns no previous state again. The shared state is only an intermediate XOR; it has no support-cardinality scope.

For each \(q\), put \(k_q=5,4,4\), respectively. For every actual tail subset \(A\subseteq\{0,\ldots,12\}\) of size \(14-k_q\), add the clause

\[
g_q\ \lor\ \bigvee_{s\in A}f_{s,q}.
\]

If \(g_q=1\), the clause holds immediately. If \(g_q=0\), the necessary conditional bound gives at least \(k_q\) true tail flags. Their complement has size at most \(13-k_q\), so a subset \(A\) of size \(14-k_q\) cannot consist only of false flags. The clause again holds. Conversely, if \(g_q=0\) and fewer than \(k_q\) flags are true, the false flags contain a subset of that size, yielding a false clause. Thus these are exactly the indicated guarded support predicates.

There are \(\binom{13}{9}=715\) clauses of length ten for mask 48, and \(\binom{13}{10}=286\) clauses of length eleven for each of masks 88 and 104. The total allocation is

\[
\boxed{4\text{ fresh variables},\quad1303\text{ clauses},\quad13490\text{ signed literals}.}
\]

The 1,287 cardinal clauses contribute \(715\cdot10+2\cdot286\cdot11=13442\) literals, and the sixteen gate clauses contribute 48. Each scope has exactly thirteen actual tail slots, with none of the three prefix slots included.

For every existing exact shaped formula and satisfying old auxiliary assignment, assign only the four fresh XOR states their displayed values. The actual old tail-flag semantics and the analytic necessity prove all added clauses. Projection simply drops these four states and preserves every old clause and primary value. A joint normalized-model theorem can compose this extension after any earlier approved existence normalizations, since the implication holds for every resulting exact shaped formula. No new normalization, permutation or factor reselection is needed by this packet itself.

Finally, actual covector linearity gives \(a(48)+a(88)=a(104)\), so the three guards cannot all equal one. At least one strengthened bound therefore holds in every formula. For the saved profile its three counts are exactly four, three and three, forcing all guards to one and producing the short contradiction in the linked tensor obstruction. The packet excludes that profile while remaining necessary for arbitrary output profiles.

Certified use requires the formal assignment theorem to recover the first prefix's actual output coefficients, the existing meanings of all three families of tail flags, the actual inverse-minor identities, and the full tensor contraction equality. The literal audit must bind those exact old atoms to the four new state equations and enumerate precisely the 715, 286 and 286 guarded scopes.
