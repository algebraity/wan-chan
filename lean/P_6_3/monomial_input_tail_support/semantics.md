# Necessary monomial contraction support

**Status: CHECKED.** This result approves exactly the 1140 original-primary
clauses emitted by `monomial_input_tail_support_packet`. It adds no variables.
Every clause is necessary for every exact ordinary length14 formula, so the
entire existing joint model is retained unchanged. The proof does not depend
on a selected-term normalization or an analytic rank lower bound.

The checked generic [Support.lean](../compact_support_averaging_lower_bound/Support.lean)
uses the actual eleven-output-coordinate polynomial multiplication tensor.
The product matrix lists the genuine products of each explicit input vector
with each monomial second input. The exact coefficient formula factors this
matrix through the output vectors and a coefficient matrix whose row is zero
at every inactive first-input position. Matrix rank is therefore at most the
number of active positions. For a nonzero single input polynomial,
`point_injective` proves its multiplication map injective by cancellation
in the actual polynomial ring. The coordinate map is injective and retains
every degree 0 through 10. Consequently `point_support` proves at least six
active positions on every nonzero input, at every ordinary formula length,
with arbitrary independent factors and zero or repeated terms allowed.

[Averaging.lean](../compact_support_averaging_lower_bound/Averaging.lean)
proves `support_plus_inactive_le`: the active position set is disjoint from
any specified inactive position set, so their two cardinalities sum to at
most the total formula length. The generic finite averaging lemmas in that
module are checked but no finite support dataset is assumed by this packet.

[Packet.lean](Packet.lean) applies these statements to the nonzero monomial
coordinate vector e_i. Its evaluation by a first input row is exactly that
row's coefficient at i. If any nine distinct positions all had coefficient
zero, they would all be inactive on e_i, while six positions must be active.
The resulting inequality 6+9≤14 is impossible. `nine_nonzero` therefore
proves that every nine-position subset contains a nonzero first coefficient.
`swap_exact` proves the full tensor's input symmetry and applies the same
argument to the independently chosen second input rows. This does not
identify the two factor arrays or assume a symmetric algorithm.

`clause_exact` uses the frozen one-hot `zero_literal_exact` theorem: a
negative zero indicator is true exactly when the actual F3 coefficient is
nonzero, including coefficient 2. The existential over the nine positions is
precisely the emitted disjunction. `circuit_satisfies_packet` proves that
every baseline circuit model already satisfies any chosen subfamily of these
nine-distinct-position clauses, in both input families.

The actual emitter chooses a particular efficient subfamily. At coordinate 0
it includes selected position 1 and eight of the ten tail positions; at
coordinate 5 it includes selected position 0 and eight tail positions; at each
of coordinates 1 through 4 it includes positions 0 and 1 and seven tail positions.
Crucially those selected positions remain actual literals in the nine-literal
clause. Under the preceding fixed-four shape they are known zero and the
clauses simplify to at least three active tail coordinates at each endpoint
and four at each middle coordinate. Their unsimplified versions are necessary
for every formula. The count is two input families times
(2 times 45 + 4 times 120), or 1140 clauses.

[Complete.lean](Complete.lean) keeps every identical primary and auxiliary
assignment of all earlier packets and adds these already true clauses. It
explicitly composes the ordinary full-polynomial rank≤14 equivalence with
baseline, projective normalization, four-evaluation shape, ten-tail ordering,
and this new packet. No fresh auxiliary extension or term reconstruction is
needed for this necessary consequence.

[audit_monomial_input_tail_support.py](../../../code/P_6_3/audit_monomial_input_tail_support.py)
constructs the expected selected and tail subsets independently by ten-bit
masks, checks nine distinct positions for every clause, translates every
literal to the exact negative zero indicator in one family and one coordinate,
and compares the complete ordered clause list at two starting variable counts.
The authenticated [emitter_audit.json](emitter_audit.json) records 1140 clauses
and no variables. Public kernel checks and standard theorem dependencies are
recorded in [verification.json](verification.json).

Matching analytic proof:
[proof.md](../../../proofs/P_6_3/monomial_input_tail_support/proof.md).
This approval asserts no search outcome or new rank bound.
