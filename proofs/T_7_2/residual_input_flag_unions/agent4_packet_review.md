# Independent review of input union support

The packet requires, separately in each input family, at least nine
of fifteen tails to have bit zero or one true and at least eleven to
have one of bits zero, one and two true. It adds 18,876 positive clauses
and 270,270 literals on ninety existing primary input variables. It adds
no variable, parity gate or flag; the ceiling stays 12,352. The
[immutable binding](agent4_packet_binding.json) authenticates the precise
ordered literals, actual contraction witnesses, complete joint theorem
and original/fresh compiler production evidence.

The [analytic proof](proof.md) applies to the genuine residual product
on two independent six-coordinate input spaces with seven output
coordinates. Its tensor entry is exactly the integer condition `i+j=k`;
degree six is retained. The normalized prefix triples `(64,1,64)` and
`(1,64,64)` each vanish when both inputs are restricted to those six
coordinates. The same fifteen original tail triples consequently give
an exact residual formula. There is no projection to a six-output tensor,
and the prefix indices are not included in these new support counts.

Fixing an actual first input vector with mask `q` gives a seven-by-six
matrix whose entry at output `k`, other input `j` is the sum of
`q_i*[i+j=k]` over the six actual input coordinates. The ordinary formula
expresses this matrix through precisely those original term indices with
first-form evaluation one. Factoring through their coordinate space bounds
the matrix rank above by the number of active indices, even with zero or
repeated factors and arbitrary outputs. An actual invertible minor of
size `n` therefore proves at least `n` active terms. The corresponding
second-family argument uses the actual commuted product, while retaining
its independent input words and its own active-index set.

The [certificate](certificate.json) retains exactly the original input
records at indices `q-1` for actual masks one through seven from the
[unchanged residual certificate](../normalized_residual_support/certificate.json).
Their lower bounds are `6,6,6,5,6,6,6`. The actual degree-six row occurs
in the selected minors for masks two, four and six. In particular mask
four has bound five; truncating away that row would change the essential
sum used here. These are actual inverse-minor lower bounds, not an outside
rank estimate or classification premise.

The three nonzero two-bit covectors evaluate each two-bit word either
zero times or exactly twice, according as its coordinate OR is false or
true. The seven nonzero three-bit covectors similarly have zero or four
true evaluations. These counts also hold when the six-coordinate word
is zero and when its higher coordinates vary. Summing over the same
tail indices and interchanging finite sums gives lower bounds
`18≤2*two_bit_union` and `41≤4*three_bit_union`. Thus the corresponding
integer union supports are at least nine and eleven. Each argument is
applied separately to the first and second families; there is no assertion
that their active sets agree. The parity evaluations are values determined
by the existing input words, not independently chosen query variables.

[Core.lean](../../../lean/T_7_2/residual_input_flag_unions/Core.lean)
uses the exact first three and first seven `Fin 63` query addresses, where
address `j` names actual mask `j+1`. The checked sums are eighteen and
41. Its pointwise identities are kernel checked on all 128 seven-bit
words; the query masks ignore bit six. `input_count_sum` interchanges
the actual fifteen-tail finite sums. `normalized_input_union_counts`
applies the closed residual `all_counts` to `.first q` on `a` and
`.second q` on `b`. The thresholds for the second input are the same
actual minor bounds, not substituted first-family evaluations. The
closed subset-cardinality theorem then yields every seven-tail and
five-tail clause at supports nine and eleven.

For each input family the two-bit block has all 6,435 increasing
seven-tail subsets, with fourteen positive literals per clause. The
three-bit block has all 3,003 increasing five-tail subsets, with fifteen
positive literals per clause. Family order is first then second, each
family's two-bit block precedes its three-bit block, subsets are
lexicographic, and each row is tail-major then bit-major. Actual tail `s`
means full term `s+2`, so its primary bit variable is
`1+7*(s+2)+bit` or `120+7*(s+2)+bit`. The used IDs range from 15 through
234 and are exactly the ninety low-three input primaries. No output,
seventh input coordinate, comparator, coefficient state or existing output
flag appears among the new literals.

The read-only [independent literal checker](verify_input_union_literals.py)
rebuilds all seven actual matrices directly from integer tensor entries,
checks all 294 scalar entries, independently checks 294 commuted-family
entries, and checks all 482 two-order minor-inverse entries against the
original records. It checks 448 scalar query evaluations, 128 actual
word-union identities, 3,840 primary-OR word cases, and every exact ordered
row against the original candidate and public nine-field certificate.
All 32,768 tail-union patterns are checked for each block: 9,949 meet
support nine and 1,941 meet support eleven. No emitter is imported. These
finite checks corroborate the actual mathematical data and literals;
the universal contraction support and joint equivalence come from Lean.

[Packet.lean](../../../lean/T_7_2/residual_input_flag_unions/Packet.lean)
constructs one final normalized formula and common existing auxiliaries.
It retains the original coefficient circuit, bilateral shape and all
fourteen first comparators, projection triplets, nineteen monomial
families, input caps four through seven, unchanged small-output XOR flags
and support counts, high input caps eight through 63, the output union
on the same sixty flags, and low input caps one through three. It adds
both new union blocks on each of those same primary input families.
The production query function for the old flags stays the identity on
`Fin 4`; no new assignment or second-family sorting is introduced.

The direct `ordinary_bound_iff_input_union_packet` type covers ordinary
exact formulas of every natural length at most seventeen, including
length zero by the existing zero-padding theorem. Its forward extension
uses one bilateral normalization and the common old flag assignment,
deriving every old and new predicate from the same exact formula.
The reverse implication is soundness of the unchanged coefficient circuit.
Independent input factors, arbitrary outputs, and original zero/repeated
terms remain permitted, with the baseline's genuine quotient interpretation.

The decisive [Root gate](../../../results/T_7_2/rank17/input_union_formal_verification.json)
has SHA-256 `ef0abd28392b62a8dee83de62558d4e787abf7948d9d8a8ffc69ec1a36e40bfe`
and checks all 153 project sources, 151 exact accepted original object
reuses and two fresh successful Core/Packet commands. The
[physical binding checker](verify_input_union_bindings.py) authenticates
the sources, actual original producer objects and copies, successful
producer records, unique original before-command manifests and actual
imported source/object tuples. It separately checks the original 153-source
joint scope and original 51-source Core scope, and physically compares
every original/fresh object version without inferring object identity
from matching source hashes. All accepted axiom reports contain only
`propext`, `Classical.choice` and `Quot.sound`.

The public [nine-field certificate](packet_literal_certificate.json)
has byte SHA-256 `0da15c21637bbdabaf80a6efef4c93d57213da51c54b456db1ed82812a5671e2`
and sorted compact mathematical SHA-256
`936bad54d7a1a2e6c5909aafedf052a84a83e3b14c348b7334bbc3e1027a37c3`.
The original unapproved candidate has byte SHA-256
`750cc2b3efa2a54049e0b476a707973f495ee49ad7459eb4d4c0b1258493f18b`.
The actual Root Core object is
`f4b2198f3d8c732dd7e83f6e9cf68bfa880c8e2f14975f90f392433a08e0d732`;
the actual Packet object is
`b7bc2ad6d16386d249ed66cdf712113837355b09b4358ffa744359a38018bc6f`.
Lean is 4.34.1, commit `5045d0056413266e57c625dcd7c365b10e377c52`, and
mathlib is `d13f23b723b8a846827a245b89c10fc7d3f11612`.
The [semantic correspondence](../../../lean/T_7_2/residual_input_flag_unions/semantics.md)
provides fresh-source reproduction. This review performs no compiler,
solver, search insertion or rank exclusion, and all eight prior bindings
remain frozen and unchanged.
