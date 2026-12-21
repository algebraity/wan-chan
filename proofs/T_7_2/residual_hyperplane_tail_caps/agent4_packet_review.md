# Independent review of the full-subset high-mask tail caps

**Status: independent packet binding passed.** The immutable
[packet binding](agent4_packet_binding.json) authenticates the exact numerical
scope, the completed universal joint theorem, and its actual compiler objects.

The exact packet scope is both independent input families, masks `8,…,63`,
and every three-element subset of the fifteen tails. It has 50,960 signed
primary clauses, 917,280 literals, and no new variables. Its input and output
allocation is 12,352. The original [proof](proof.md) also discusses masks two
and three and optimized first-family windows; the
[full-subset specialization](full_subset_scope.md) fixes the scope reviewed here.
Neither addendum is emitted by this packet.

The bound comes from specific actual seven-dimensional root edges in the
closed [internal support certificate](../rank_16_lower_bound/certificate.json).
At root 199 the basis is `[1,2,4,8,16,32,64]`. For every selected `q`, position
`q−1` selects its actual child and map: child 191 for `8≤q<16`, child 182 for
`16≤q<32`, and child 163 for `32≤q≤63`. Each child has its universal support
bound fifteen. These bounds use the complete internal induction authenticated
by [the lower16 release binding](../rank_16_lower_bound/agent4_formal_binding.json).
They are not obtained by subtracting one from a total rank lower bound.

The 56 actual covers in
[Core.lean](../../../lean/T_7_2/residual_hyperplane_tail_caps/Core.lean)
use the checked full T7 identity `H((P a)(Q b))=ab` and every explicit coordinate
equation `P(Cj)=Σ Bi(zj)i`, with `q·zj=0`. Thus an active transformed child
form gives an active original form on the actual kernel of `q`. No output
coordinate is dropped in this argument. The root coordinate function is the
original seven-coordinate first form, and the binary annihilator of that
kernel is exactly `{0,q}`. For every exact formula, of any length `r`,
therefore at least fifteen first forms are outside `{0,q}`. Commutativity and
the proved input-swap lemma give the same result for the independent second
family. This argument does not identify or independently permute the two
families.

In the existing normalized seventeen-slot formula the first prefix is `64,1`
and the second prefix is `1,64`; both prefix forms are outside `{0,q}` for
every selected query. The tail words in each family are nonzero and below 64.
Removing the two good prefix positions leaves at least thirteen good tails
out of fifteen. A tail word is good precisely when it differs from `q`, so
at most two tails equal `q`. This is simultaneous in the same formula for
all 56 queries and both input families. No condition on whether outputs
vanish or repeat is introduced.

The six-bit predicate `differentLow` is the disjunction of six actual bit
inequalities: positive input bit for a zero query bit, negated input bit for
a one query bit. On tail words in `1,…,63`, it is exactly the predicate
outside `{0,q}`. The range premise matters: the zero word satisfies the
inequality disjunction for these queries but is inactive on every kernel,
and a high-bit word can share its low bits with `q`. The earlier shape
clauses supply both nonzero and high-bit-zero conditions. Requiring a good
word in every three-tail subset is exactly the cap of two equal words.
The existing closed subset-cardinality theorem makes this bridge for all
subsets, without a sorting premise.

The numerical clause order is first family, then second family; masks
ascending from eight through 63; lexicographic three-tail subsets; ascending
tail positions and ascending bit indices zero through five. Tail `s` means
actual term `s+2`. Its first variable is `1+7(s+2)+bit`; its second variable
is `120+7(s+2)+bit`. A forbidden one contributes a negative literal. Each
three-tail clause has eighteen different primary input variables, and every
family/query has exactly 455 clauses. In total there are 425,880 positive
and 491,400 negative literal occurrences. Only the 180 low input coordinates
are used, with variable IDs between 15 and 237; no output or existing
auxiliary variable is referenced.

The read-only [literal checker](verify_tail_literals.py) reconstructs every
ordered clause independently of the generator and compares the exact public
nine-field certificate to the original unapproved candidate. It checks
107,520 actual low-word truth cases, 105,840 normalized nonzero support
bridges, all 32,768 fifteen-tail equality patterns (121 satisfy cap two),
and 7,168 actual annihilator cases. It also compares the complete table to
the frozen root/child/map/coordinate data, checks 2,842 actual tensor vector
identities (19,894 scalar identities), 348 coordinate vectors, and every
selected Core cover address. The extra two low-query rows are checked as
table metadata only and are absent from the emitted scope.

[Packet.lean](../../../lean/T_7_2/residual_hyperplane_tail_caps/Packet.lean)
defines `TailInputClauses` with exactly those 56 queries and all triple
subsets on both families. `tail_clauses_of_normalized` obtains both caps from
the same exact normalized formula. `tail_same_final_formula_extension`
constructs one set of primary words and auxiliaries satisfying shape, all
fourteen first comparators, the original coefficient circuit, projected
output triplets, all nineteen monomial families, the existing masks-four-
through-seven input caps, and the same selected small-output XOR flags,
then adds `TailInputClauses`. For the production small outputs, `chosen` is
the existing identity on `Fin 4`. The new cap clauses require no extension
or alteration of those variables.

`ordinary_bound_iff_tail_packet` zero-pads any original length at most
seventeen, applies that joint extension, and conversely extracts the
original exact formula from the retained coefficient circuit. Its entire
statement retains all five preceding packets on one final assignment. The
algorithm families remain independent, and original zero/repeated terms
and arbitrary outputs remain allowed. Numeric truth checks are separate
from acceptance of this universal joint kernel theorem.

The decisive [clean Root compiler gate](../../../results/T_7_2/rank17/tail_hyperplane_formal_verification.json)
has SHA-256 `b39c7cc1e4e5793565b314c176ca21b7078a7c089d56aef1850b42c01ca7221e`.
It contains the full 147-source closure, 145 exact original accepted object
reuses, and two fresh successful Core/Packet commands. The independent
[physical binding checker](verify_tail_bindings.py) rehashes all current
sources, original accepted objects, copied objects, original unique
before-command manifests, and every actual imported source/object tuple.
All 147 preserved manifests and 2,728 tuples pass. All 4,323 axiom reports
use only `propext`, `Classical.choice`, and `Quot.sound`. The original accepted
Agent 3 joint scope independently passes the same physical checks; its
146-source Core scope has 2,582 tuples and 4,318 standard reports. All 147
original and Root object pairs are actually byte-equal. Source equality is
never substituted for object equality. Earlier failed compilation attempts
are absent from the accepted producer chain.

The final Core source is `64bc3b94040b3f8ef9d81ffd6639c5946624a225d2b8d796e66795f1099e4566`,
and its actual object is `a0f12a57a6081f1220ccee965e118989301035fed373064fbdc564efbac95556`.
The final Packet source is `3f396d675c9c76bfcb6f2e47cd2ebe652121957724c4dd50536b1d10f324a229`,
and its actual object is `83646bc401b403c59d6d441ae147594c569bdd43ea16b416204e1a4917c4b88c`.

The exact nine-field [literal certificate](packet_literal_certificate.json)
has byte SHA-256 `f5b32635dff5e419b916b9a20eb4ffc7c4463d85b728cf026e3dbd8926a79828`,
and sorted compact nine-field SHA-256
`fab634c32c7a54a52aad613ecc257b539663fbe9c514fc189cde3c9198a35f9b`.
The original unapproved candidate's immutable bytes have SHA-256
`7766fa23dc8f077fede8118452d69e9be7cb8492426e3f3a0a011db45b4bdbc9`.
The production generator was not imported by the independent literal checker.

Both accepted scopes use Lean 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`, and mathlib
`d13f23b723b8a846827a245b89c10fc7d3f11612`.
[The Lean semantic correspondence](../../../lean/T_7_2/residual_hyperplane_tail_caps/semantics.md)
includes a fresh-source reproduction command. This independent review runs
neither Lean nor a solver and makes no search-insertion, SAT/UNSAT, or
exact-rank claim. All preceding packet and lower16 bindings remain unchanged.
