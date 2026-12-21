# Conditional T₆ rank-fourteen transfers to T₇(2)

This result keeps its external premise explicit. Let \(h_n\) denote
[RankFourteenCertification.NoThirteen](../../../lean/T_6_2/rank_14_certification/Bridge.lean):
there is no ordinary thirteen-slot mask formula for the actual coefficient
tensor of \(\mathbb F_2[x]/(x^6)\).
Under that premise the same module proves
ordinary_length_at_least_fourteen for arbitrary independent field-vector
formulas of every length.

The mathematical conditional conclusions are:

1. \(\operatorname{rank}T_7(2)\ge16\).
2. In a seventeen-slot bilaterally normalized formula, at least fourteen of
   the fifteen residual outputs have a nonzero restriction to coefficients
   zero through five.
3. Every ordinary \(T_7(2)\) formula has at least twelve terms whose first
   and second restrictions to \(\operatorname{span}(1,x,\ldots,x^4)\), and
   whose output restriction to coefficients zero through five, are all
   nonzero. The same bound holds entirely on the fifteen tails after
   bilateral normalization.

All of these conclusions have \(h_n\) as a hypothesis at the Lean boundary.
They do not strengthen the unconditional scope of the earlier closed
analytic \(T_6\) lower-thirteen theorem.

## Exact residual projection and output support

The [bilateral construction](../bilateral_socle_normalization/proof.md)
extracts two canonical socle terms and leaves the actual tensor
\[
R(i,j,k)=[i+j=k],\qquad 0\le i,j\le5,\quad0\le k\le6.
\]
Discarding output coordinate six gives the genuine \(T_6(2)\) multiplication
tensor, with the same two independent input covectors. There is no cyclic
wrap and no change of tensor basis.

For an exact residual formula, retain just the indices with nonzero
low-six output vectors. All omitted terms vanish after projection. The
retained terms constitute an exact ordinary \(T_6(2)\) formula. Applying
ordinary_length_at_least_fourteen with \(h_n\) gives at least fourteen retained
terms. This proves conclusion 2.

The same argument gives \(\operatorname{rank}R\ge14\). The explicit two-way
rank equivalence in the bilateral proof is
\(\operatorname{rank}T_7(2)=2+\operatorname{rank}R\), so conclusion 1 follows.
Equivalently, for any original exact length \(r\) formula the bilateral
construction supplies an exact length \(r-2\) residual formula; such an
original formula necessarily has \(r\ge2\), and \(14\le r-2\) gives \(r\ge16\).
This argument includes all possible ordinary formula lengths and imposes no
symmetry or essentiality assumption.

In the normalized seventeen-slot case, at most one residual output is zero
on its first six coordinates. The exact primary-bit constraint is therefore
the positive disjunction of the twelve low-six output bits for each pair
of distinct residual positions. There are \(\binom{15}{2}=105\) clauses,
1,260 literals and no new variables. A pair of zero low-six outputs violates
its clause, and if there is at most one such output every pair clause holds.

## Exact low-five restriction and two appended T₆ terms

Restrict both \(T_7\) inputs to \(V_5=\operatorname{span}(1,x,\ldots,x^4)\),
and discard output coordinate six. Retain only terms with both restricted
input forms nonzero and projected output nonzero. This gives an exact
ordinary formula of length \(m\) for
\[
\operatorname{span}(1,x,\ldots,x^4)^2\longrightarrow
\mathbb F_2[x]/(x^6).
\]
Extend these input forms by zero at \(x^5\) and append the two genuine
\(T_6\) triples \((32,1,32),(1,32,32)\). For
\(a=h+a_5x^5,b=g+b_5x^5\), the actual identity
\[
ab=hg+a_5b_0x^5+a_0b_5x^5
\]
proves that this is a full ordinary \(T_6\) formula of length \(m+2\).
Under \(h_n\), \(14\le m+2\), so \(m\ge12\). This proves conclusion 3.

The two canonical \(T_7\) terms are inactive on the specified input
restriction, so the count is on fifteen residual positions after
normalization. With the existential witness flags of the
[three-slot support encoding](../projected_three_slot_support/proof.md),
three forward clauses per position plus the positive clauses on every
four-position subset give this conditional count. The packet has fifteen
flags and \(45+\binom{15}{4}=1,410\) clauses.

For a final exact normalized formula, choose each witness flag as the actual
three-slot predicate. This satisfies the older lower-eleven clauses as well
as the new lower-twelve clauses. A previously chosen nonunique witness
assignment need not survive unchanged: the joint existence theorem must
permit reselection of those flags and preserve every predicate that uses
them. Exact paired-input flags have a different meaning and must not be
silently identified with these witness flags.

## Discharging the premise at the combined certification boundary

The earlier [T₆ rank-fourteen certification](../../../results/T_6_2/rank_14_certification/result.md)
supplies \(h_n\) through an independently verified strengthened-CNF
refutation and its reviewed ordinary-model extension. Its
[semantic explanation](../../../lean/T_6_2/rank_14_certification/semantics.md)
explicitly distinguishes that external evidence from its conditional Lean
theorem.

The frozen
[independent RAM replay](../../../results/T_6_2/rank13/independent_ram_verification.json)
has SHA-256

    6468f8677bba783cba267b3311df1b729115e83b61b766c6d02aa7159e9c66c4

It records solver exit 20, checker exit 0, and an accepted global empty
clause for 207,651 original clauses and 719,681 derived clauses. The exact
207,651-clause input has SHA-256

    7e4a01ea368fbbe65117afb512ee105d3046b3529cb2ce73966c7b53f754946e

Proof transport was an anonymous pipe with authenticated axioms in a sealed
memory file; no proof bytes were stored.

The
[fresh conditional bridge audit](../../../results/T_6_2/rank13/final_bridge_formal_verification.json)
has SHA-256

    901847551b7c40073c56fe2c81d20d7c466920b57329fcebe3788e0f289898a3

Together with the earlier exact packet/model bridge and final manual
certification, these records establish the prior ordinary result. A new
certification using this transfer must explicitly retain those dependency
links and the exact \(T_7\)-to-\(T_6\) projection/extension proof.

No new axiom declaration or admitted proof is licensed by the earlier replay.
The conditional Lean theorem continues to display \(h_n\). Any use of the
result is externally certified through that cited prior evidence, rather
than an unconditional kernel proof of the refutation. Literal allocation
and a complete joint formula/auxiliary extension remain necessary for a
new solver packet.
