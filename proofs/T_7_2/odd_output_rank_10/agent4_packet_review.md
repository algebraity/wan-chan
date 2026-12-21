# Independent release review of the odd-output rank-ten theorem and support packet

The actual odd-output tensor has unrestricted ordinary rank exactly ten over
`F₂`. Its dimensions are `6 × 6 × 3`, and its coefficient is one precisely
when the natural equality `i+j=2*k+1` holds. The outputs are the actual
residual degrees `1,3,5`. The closed theorem
`TanukiT72.OddOutputRankTen.ordinary_rank_exactly_ten` in
[Projection.lean](../../../lean/T_7_2/odd_output_rank_10/Projection.lean)
states both the lower bound for every natural term length and existence of
a ten-term formula. The lower side assumes only these 108 standalone
coefficient equations. It has no full-residual premise, symmetry premise,
nonzero-factor premise, or restriction on repeated terms. This exact rank
concerns the projection; it does not determine the rank of the full T7 tensor.

The [complete mathematical proof](proof.md) and
[independent analytic review](agent4_native_review.md) agree with every
definition and universal argument in the seven concrete Lean sources.
Right reversal of the second factor takes the actual slice space to
`span{N²,N,I}`, with `N(i,j)=[j=i+2]`. The seven actual ranks are
`2,4,4,6,6,6,6`. [Core.lean](../../../lean/T_7_2/odd_output_rank_10/Core.lean)
checks the reversal, actual operators, inverses and coordinate subspaces,
and derives each active matrix factorization from an arbitrary finite
ordinary formula. Separate input families remain separately quantified.
The original minor addresses and inverse entries are bound to the frozen
residual data; degree six is retained in the full residual until the explicit
projection onto degrees one, three and five.

[RankTight.lean](../../../lean/T_7_2/odd_output_rank_10/RankTight.lean)
constructs actual left and right inverses for a rank-tight matrix
factorization. Its equations `C=L*M` and `B=M*D` force constituent row and
column membership. For an invertible tight slice it proves `C*X*B=I`,
forcing each diagonal constituent pairing to be one. These generic facts
apply to arbitrary finite term sets; finite word checks do not replace them.

[Profiles.lean](../../../lean/T_7_2/odd_output_rank_10/Profiles.lean)
derives the seven necessary nine-term output multiplicity profiles from
natural-number slice inequalities using `omega`. Its seven typed arrays
match the frozen certificate exactly, with an additional zero count for
output word zero. [Lower.lean](../../../lean/T_7_2/odd_output_rank_10/Lower.lean)
excludes both profile classes. With three pure highest-degree outputs,
two tight nonunit queries cover every other output word. Their coordinate
constraints force the pure sum to contain an invertible four-by-four minor
on actual indices `0,1,4,5`, contrary to its rank at most three. With four
pure outputs, an actual constituent of the tight `N²` slice is also active
in a tight unit. Its column belongs to the socle, its row annihilates the
radical, and the unit inverse fixes the socle. Its inverse pairing is
therefore both zero and one. `extract_nonzero` removes only zero projected
outputs while preserving every standalone coefficient equation. Thus the
final lower bound permits zero and repeated original factors and covers
every natural length, including lengths below nine.

[Witness.lean](../../../lean/T_7_2/odd_output_rank_10/Witness.lean)
contains the exact ten-term witness. All thirty mask literals match
[witness.json](witness.json). The kernel checks its 108 coefficients, and
a symbolic sum rearrangement proves its bilinear identity for all inputs.
The [independent finite checker](verify_odd_certificate.py) and
[frozen finite receipt](agent4_native_verification.json) separately check
the concrete operators, both orders of all original inverse minors,
11,440 output-code compositions through length nine, all sixteen forced
minors, the 108 witness coefficients and all 4,096 input pairs. These native
checks corroborate finite identities; the universal lower theorem is a
kernel proof with only `propext`, `Classical.choice` and `Quot.sound`.
No module-action theorem, tensor additivity, orbit census, unsuccessful
formula search, outside rank bound or native axiom is a premise.

Projection of any exact full `6 × 6 × 7` residual formula gives this exact
odd tensor. `residual_odd_support` consequently proves at least ten
nonzero odd outputs, for arbitrary term lengths. In the normalized T7
seventeen-slot formula the two canonical prefix outputs have only bit
six, so these ten nonzero odd outputs belong to the same fifteen tails.

The new packet has exactly 5,005 positive six-literal clauses and 30,030
literals, with no fresh variables: allocation stays at 12,645. Every
increasing six-tail subset occurs in lexicographic order. Its literals
are precisely the unchanged odd-output OR flags `12630+s`,
`s=0,...,14`. The [literal checker](verify_union_literals.py) independently
reconstructs all nine mathematical certificate fields and every ordered
row. It also reconstructs the preceding sixty OR-definition clauses from
the actual output primary variables at bits `1,3,5`, checks their 240 truth
cases, and checks all 32,768 tail-flag patterns. A clause family holds
precisely when at most five flags are false, equivalently when at least ten
are true. The exact original candidate bytes and the pure
[public certificate](packet_literal_certificate.json) match.

[Packet.lean](../../../lean/T_7_2/odd_output_rank_10/Packet.lean) uses
`gates_sound` to prove the new clauses for the existing coupling auxiliary
assignment. `preserve_existing_auxiliary_assignment` retains any existing
predicate and the same coupling assignment. The joint equivalence
`ordinary_bound_iff_odd_union_packet` constructs one common normalized
formula and retains bilateral shape, all fourteen first-input comparators,
the original coefficient circuit and input-pair gates, projected triplets,
all nineteen monomial families, input caps four through seven, all sixty
small-output flags and their support clauses, high input tail caps eight
through sixty-three, the unchanged small-output union, low input caps one
through three, both low-bit input unions, and the complete preceding
alternating coupling packet. All 293 coupling flags, its original equality
triggers and its fifteen odd-output OR flags keep their exact meanings.
The backward direction consumes the unchanged coefficient circuit;
`original_circuit_genuine` proves actual multiplication in `F₂[x]/(x⁷)`.
Zero padding covers every ordinary length at most seventeen.

The decisive [clean Root release gate](../../../results/T_7_2/rank17/odd_union_formal_verification.json)
has SHA-256 `12be03082e01dfd598800741d38fc37c36e87ab55aefd77f401f5d23b34cbc34`.
It authenticates the full 167-source closure with seven fresh successful
kernel commands and 160 exact accepted object reuses. The
[read-only release checker](verify_odd_bindings.py) physically rehashes
every source and actual original successful command object, all 167
preserved original before-command manifests, 4,153 imported source/object
tuples, final objects and all 4,429 standard-only axiom reports. All 160
prior source/object versions exactly match the accepted clean coupling
gate. All seven new object versions physically match the original accepted
O10 producers. The typed profile arrays and witness masks are compared
against their actual frozen JSON values, rather than inferred from matching
source digests.

The original Projection and joint Packet audits remain unchanged and
honestly retain one historical T6 Contraction producer with no recorded
before-command manifest. The historical joint therefore has 166 such
manifests, not 167. Its actual Contraction object differs from the clean
accepted version even though its source is identical. Both actual object
versions are rehashed and the difference is recorded. The clean Root gate
uses the accepted later producer and has complete actual before-command
provenance; this is not attributed retroactively to the historical audit.
The first five standalone original component scopes already have complete
before-command provenance. Source equality never substitutes for object
equality.

The [immutable release binding](agent4_packet_binding.json) records these
mathematical, semantic, numeric and physical checks and preserves all ten
earlier packet bindings. Reproduce the release authentication with
`python -B proofs/T_7_2/odd_output_rank_10/verify_odd_bindings.py`;
`--candidate` additionally authenticates the exact retained original
candidate bytes. This checker performs no Lean compilation, solver launch,
production replay or insertion. Actual insertion and process acknowledgments
belong to a separate Root receipt.
