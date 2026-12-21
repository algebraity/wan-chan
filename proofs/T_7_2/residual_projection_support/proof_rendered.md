This is a rendering correction to [proof.md](proof.md). Only missing opening inline-math delimiters were restored; all mathematical text and witness data are unchanged. The preserved source has SHA-256 `3e569a4f2f1a3afe78a8b71b1f991fe66c695975e29827e99bda3cc606ad275c`.

# At least thirteen normalized residual outputs survive projection to T₆

Let \(R\) be the actual \(6\times6\times7\) tensor
\([i+j=k]\) for \(0\le i,j\le5,0\le k\le6\). Its two input spaces consist of
six independent monomial coordinates, and its outputs have seven actual
coordinates. Consider any exact ordinary length-\(m\) formula for \(R\).

Discard output coordinate six. For every \(k<6\), the retained tensor entries
are exactly \([i+j=k]\) on \(0\le i,j,k\le5\), so the projected formula is an
exact ordinary formula for genuine \(T_6(2)=\mathbb F_2[x]/(x^6)\) multiplication.
No input coordinate or functional changes.

Let \(S\) be the indices whose projected output vector is nonzero. Removing
every other term preserves all projected coefficient identities, since its
six output coordinates vanish. Enumerating \(S\) gives an exact ordinary
\(|S|\)-term \(T_6(2)\) formula, with arbitrary independent input factors.
Apply the closed analytic theorem
[KerA2Exclusions.ordinary_length_at_least_thirteen](../../../lean/T_6_2/ker_a2_exclusion_packet/Exclusions.lean).
It proves

\[
\#\{s:(c_s(0),\ldots,c_s(5))\ne0\}\ge13.
\]

This theorem has no external `NoThirteen` hypothesis. The externally certified
ordinary rank-fourteen result is not used. The argument handles arbitrary
formula lengths and repeated or zero input/output factors.

## The normalized seventeen-slot consequence

The [bilateral normalization](../bilateral_socle_normalization/proof.md)
supplies a fifteen-term exact residual formula. Hence at least thirteen of
those fifteen outputs have a nonzero low-six restriction. At most two tail
outputs can have their first six bits zero, which includes both zero and
the pure socle output mask 64.

For each three distinct residual positions, take the positive disjunction
of their eighteen actual output bits of indices zero through five. All these
clauses hold precisely when at most two positions have all six bits zero:
three such positions would violate their clause, and every other triple
contains a position with a true bit. There are \(\binom{15}{3}=455\) clauses
and no auxiliary variables.

These are necessary clauses for the same normalized residual formula. They
change no primary assignment and depend only on its actual projected
outputs. A joint existence theorem first constructs the final bilateral
formula, then supplies its coefficient/comparator auxiliaries and these
necessary clauses. Original auxiliary assignments need not survive the
normalization. Exact tail indices and output-bit literal numbering require
their own binding before use.

The same projection also proves the unconditional analytic lower bound
\(\operatorname{rank}R\ge13\), and the explicit bilateral rank equivalence
therefore gives \(\operatorname{rank}T_7(2)\ge15\). No claim of a closed lower
bound sixteen follows from this argument.
