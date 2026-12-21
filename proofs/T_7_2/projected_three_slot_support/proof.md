# Three-slot projected support and an exact existential flag encoding

Let \(A=\mathbb F_2[x]/(x^7)\), with arbitrary independent input forms
\(\alpha_s,\beta_s\) and actual output vectors \(c_s\) in an exact ordinary
formula. Put \(V_k=\operatorname{span}(1,x,\ldots,x^{k-1})\). The following
necessary counts refine the [two-input coupled bounds](../low_degree_coupled_support/proof.md):

| Required input restrictions | Required output restriction | Minimum number of terms |
| --- | --- | --- |
| Both nonzero on \(V_2\) | Output coordinates 0–2 are not all zero | 3 |
| Both nonzero on \(V_3\) | Output coordinates 0–4 are not all zero | 6 |
| Both nonzero on \(V_4\) | \(P(c_s)\ne0\), for \(P\) with rows \([109,54,10,40]\) | 9 |
| Both nonzero on \(V_5\) | Output coordinates 0–5 are not all zero | 11 |

These predicates require a nonzero low-three, low-five or low-six output vector.
Zero and repeated terms remain allowed. All counts are unconditional for
ordinary formulas and use no external refutation or minimality premise.

## Delete zero factors in the actual projected formula

For each row of the table, restrict both inputs to its stated \(V_k\) and
apply the stated linear output projection. Remove a term if either input
restriction or its projected output is zero. Every removed tensor term is
zero, so the retained terms still form an exact ordinary formula for the
actual projected restriction. Their number is exactly the support counted
in that row.

For \(k=2,3\), this projected tensor is full polynomial multiplication on
\(V_k\), with output coefficients through \(2k-2\): all those degrees are
retained in \(A\). Every nonzero input contraction has a shifted triangular
\(k\times k\) minor with diagonal one. Summing the point support bounds on
the \(2^k-1\) nonzero inputs counts each nonzero first form \(2^{k-1}\) times.
Thus the retained count \(m\) obeys

\[
2^{k-1}m\ge k(2^k-1),
\]

which gives \(m\ge3\) for \(k=2\) and \(m\ge6\) for \(k=3\).

For \(k=4\), the exact projection identity and invertible change of input
basis in the coupled-support proof turn the retained formula into native
\(\mathbb F_4[\varepsilon]/(\varepsilon^2)\) multiplication. The closed
[LocalRankNine.at_least_nine](../../../lean/C_6_2/rank_12_lower_bound/Local.lean)
therefore gives \(m\ge9\), including the deletion of terms with \(P(c_s)=0\).

For \(k=5\), retaining output coefficients below six gives multiplication
\(H_5\times H_5\to\mathbb F_2[x]/(x^6)\). Append the two actual \(T_6\) socle
terms exactly as in the coupled-support proof. The resulting formula has
length \(m+2\), so the closed
[ordinary_length_at_least_thirteen](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean)
gives \(13\le m+2\), hence \(m\ge11\). The theorem with an external
`NoThirteen` hypothesis is not used.

## The exact small kernel of the native projection

For seven-bit output masks, \(P(c)=0\) holds exactly for

\[
K=[0,21,42,63,65,84,107,126].
\]

Indeed the restriction of \(P\) to the first four coordinates is invertible,
as verified by the inverse columns in the coupled-support proof. Hence
\(\dim\ker P=7-4=3\), so its kernel has exactly eight binary vectors. Direct
dot evaluation of the four rows \([109,54,10,40]\) on each listed mask is zero,
and the eight listed masks are distinct. They therefore exhaust the kernel.
Alternatively this exact mask predicate can be checked on all 128 words.

## An existential witness flag is sufficient

Let \(p(s)\) be any one of the four actual three-slot predicates in the table.
Introduce Boolean flags \(D_s\), require only

\[
D_s\Longrightarrow p(s),
\]

and require at least \(L\) true flags. The exact logical equivalence is

\[
(\exists D:\ \forall s, D_s\Longrightarrow p(s),\quad
\#\{s:D_s\}\ge L)
\quad\Longleftrightarrow\quad
\#\{s:p(s)\}\ge L.
\]

For the forward implication the true-flag set is contained in the actual
support set, so cardinality is monotone. For the reverse implication choose
\(D_s\) to be the truth value of \(p(s)\). There is no assertion that every
satisfying flag assignment must equal that truth value; the equivalence is
over its existential auxiliary extension. This encodes the actual support
bound exactly without requiring reverse implications for each flag.

For a low-coordinate nonzero predicate, \(D_s\) implying it is the single
clause \((\neg D_s)\lor\bigvee\text{(the actual coordinate bits)}\).
Thus the first, second and fourth rows need three forward clauses per term,
one for each of their three restrictions.

For the native row, use two such forward clauses for the input restrictions.
For each \(z\in K\), also use the clause

\[
(\neg D_s)\lor\operatorname{differentWord}(c_s,z).
\]

Here `differentWord` is the disjunction of all seven bit inequalities to
the actual word \(z\): a zero target bit contributes the positive primary,
and a one target bit contributes its negation. These eight clauses are
equivalent to \(D_s\Longrightarrow P(c_s)\ne0\). No parity auxiliary is needed.

## Fifteen-tail specialization and common-formula extension

In the [bilateral canonical shape](../bilateral_socle_normalization/proof.md),
the two fixed terms have, respectively, first and second mask 64. Each
vanishes in the relevant input restriction, so neither contributes to any
of the four three-slot supports. The proved counts therefore hold on the
fifteen residual terms in a seventeen-slot formula.

At least \(L\) true flags among fifteen is exactly the positive disjunction
on every subset of size \(16-L\). The existential packet counts are

| Input dimension | Lower bound | Forward clauses | Subset clauses | Total clauses | New flags |
| --- | --- | --- | --- | --- | --- |
| 2 | 3 | 45 | 105 | 150 | 15 |
| 3 | 6 | 45 | 3,003 | 3,048 | 15 |
| 4, native projection | 9 | 150 | 6,435 | 6,585 | 15 |
| 5 | 11 | 45 | 3,003 | 3,048 | 15 |

For a fixed exact normalized formula, choose each new flag as its actual
three-slot predicate. Every forward clause and subset clause then holds,
without changing a primary bit. The coefficient gates, comparators and other
necessary-support flags can be assigned from this same final formula.
An earlier normalization may change labeled primaries and requires rebuilding
its auxiliary extensions as usual.

These flags have the existential witness meaning proved here. They cannot
be identified with an already fixed exact two-input coupled flag: imposing
the extra output condition on every such earlier true flag would be a
different, generally unjustified condition. Fresh IDs or a separately proved
compatibility theorem are required. Field/mask interpretation, cardinality
and literal allocation must all be checked before any packet is used.
