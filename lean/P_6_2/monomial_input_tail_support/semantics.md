# Same-assignment monomial tail clauses

`Packet.lean` names the exact positive clause scope: independently in each input family and for each coordinate 0 through 5, every subset of ten tail positions at coordinates 0 and 5, or nine positions at coordinates 1 through 4, contains a true existing primary bit. Tail indices are exactly positions 3 through 15.

`monomial_prefix_activity` checks all six actual monomial inputs against the normalized rows of masks 1, 32 and 63. The genuine multiplication-by-nonzero-input theorem supplies six active positions; subtracting the actual prefix contribution yields tail minima 4, 5, 5, 5, 5, 4. `same_assignment_necessity` proves these clauses from every baseline/shape model on its identical primary and auxiliary assignment. The independently arbitrary second input factors use a coefficient-preserving swap, without a symmetric-formula premise.

`Complete.lean` retains the prior exact tail comparator packet and proves joint existence equivalent to every ordinary genuine full-polynomial formula of length at most sixteen, including shorter formulas by zero padding. This packet adds no variables and leaves every previously assigned product, sum, middle-evaluation and comparator value intact.

The exact finite subset scope has 6,864 positive clauses and 62,920 literal occurrences; the matching [analytic proof](../../../proofs/P_6_2/monomial_input_tail_support/proof.md) explains this count. `verification.json` records successful checking of the two new modules and hash-authenticated dependencies with only standard Lean axioms. Root separately authenticates every emitted literal and deterministic subset enumeration before solver application.
