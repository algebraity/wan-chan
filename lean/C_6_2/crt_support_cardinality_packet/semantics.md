# Semantic correspondence of the CRT cardinality packet

Status: `Clauses.lean`, `CountBridge.lean`, and the closed mathematical link
`Link.lean` all passed kernel checking. Their source/object bindings and
standard-axiom audits are in `../rank_12_lower_bound/verification.json`.

`Clauses.lean` models the exact clauses emitted by
`code/C_6_2/cardinality.py`. A six-bit word is the original first-covector mask,
with bit zero the x^0 coefficient. For each of eleven summands one fresh
indicator states membership in [21,42,63]. `membershipClause` consists of the
six literals blocking one target word followed by the indicator or its
negation. `membership_exact` kernel-checks all 128 word/indicator assignments
and proves that all 64 clauses hold exactly when the indicator has the stated
membership value.

The explicit nine-subset and three-subset lists match Python's lexicographic
`itertools.combinations(range(11),9)` and `combinations(range(11),3)`.
`positive_exact` checks all 2048 indicator assignments: the 55 positive
nine-subset clauses hold exactly when at least three indicators are true.
`negative_exact` checks those same assignments: the 165 negative three-subset
clauses hold exactly when at least nine are false. `clause_counts` verifies
11*64+55+165=924 clauses; `subset_shapes` checks their lengths and absence of
repeated positions. The packet uses eleven fresh indicator variables.

`CountBridge.lean` proves that true/false list counts of these actual mask
membership bits equal the exact corresponding subtype cardinalities. Its
proof is a generic list-count/finite-sum identity, not a numerical estimate.
`Link.packet_sound` instantiates the closed genuine-tensor support-count
result from `rank_12_lower_bound/Final.lean` and proves that every hypothetical
rank-eleven formula satisfies precisely these membership and count clauses.
The first group needs three terms and its complement needs nine; all eleven
positions belong to exactly one group. `count_partition` and
`packet_unsatisfiable` prove the two count requirements are inconsistent.
Thus the packet is mathematically sound for the intended ordinary search.

The two input covectors and output vectors remain independent; only the
first-covector word determines the indicator. The new variables do not
restrict coefficient values beyond the proved mathematics.

All finite checks use ordinary Lean kernel `decide`, and the printed audits
contain only `propext`, `Classical.choice`, and `Quot.sound`, with no custom
axioms, `sorry`, or `native_decide`. Source/compiled-artifact checks are in
`../rank_12_lower_bound/verification.json`. The matching analytic proof and
literal/table comparison script are in
`proofs/C_6_2/crt_support_cardinality_packet`. The Python verifier compares the
actual generator's signed literals, ordering and fresh numbering with these
explicit tables. Lean proves Boolean clause semantics and mathematical
soundness; it does not parse Python source or numeric DIMACS files. The parent
CDCL record states the separate emitted-file and in-memory proof verification.
