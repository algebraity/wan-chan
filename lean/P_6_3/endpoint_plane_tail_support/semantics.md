# Necessary endpoint-plane support

Status: Packet and Complete passed Root's independent public kernel checking,
with the full audit at
[endpoint_plane_tail_support_formal_verification.json](../../../results/P_6_3/rank14/endpoint_plane_tail_support_formal_verification.json).
The authenticated earlier scratch check and the public check provenance are
recorded in [verification.json](verification.json). Root manually reviewed
both proofs and the exact emitter and approved this necessary packet. This
approval asserts no search outcome or new exact tensor rank.

[Packet.lean](Packet.lean) concerns actual full polynomial multiplication
F3[x] below degree 6 by F3[x] below degree 6, retaining output coefficients of
degrees 0 through 10. Its `coefficientExact` premise allows independently
chosen first and second covectors and arbitrary output vectors; zero and
repeated formula positions are permitted. It imposes no symmetry on a formula.

`endpoints` is the input list (1, x^5), spanning the plane E. The actual
`Support.productMatrix endpoints` has 11 rows and 12 columns, indexed by an
endpoint input and a second-input monomial. `endpointColumns` selects
(0,0), ..., (0,5), (1,1), ..., (1,5), with every output row retained.
`endpoint_minor` proves that this 11 by 11 submatrix is the identity over the
actual field F3: its selected products are precisely 1, x, ..., x^10.
The proof checks all 121 entries with kernel-reduced `decide`; no external
rank calculation or finite-data certificate is a premise.

The frozen [Support.lean](../compact_support_averaging_lower_bound/Support.lean)
factors the actual restricted product matrix through the formula output
vectors and the rows of the factor matrix. Inactive first-input positions
have zero factor rows. Applying its `inverse_minor_support` to the identity
minor and identity inverse, `endpoint_support` proves at least eleven active
positions on E for every exact ordinary formula of every length.
`endpoint_active` identifies such activity exactly with a nonzero coefficient
at input degree 0 or degree 5. Coefficient 2 is a nonzero field value and is
included by this statement.

For length 14, `four_endpoint_nonzero` applies the frozen
[Averaging.lean](../compact_support_averaging_lower_bound/Averaging.lean)
`support_plus_inactive_le` theorem. If all four distinct positions of any
specified set were inactive on E, at least eleven active and four inactive
positions would give 15 <= 14. Hence some position in every four-position
set has a nonzero endpoint coefficient. Applying the frozen
`PointCardinality.swap_exact` proves the same statement for the independently
chosen second covectors, using commutativity of the target tensor.

`Clause` is the existential disjunction of the existing negative zero atoms
at coordinates 0 and 5 of the four positions. Under each primary one-hot
ternary domain, `clause_exact` uses `zero_literal_exact` to prove that a
negative zero atom holds exactly when the decoded F3 coefficient is nonzero.
`circuit_satisfies_packet` obtains the actual coefficient formula from the
existing `Circuit` and proves both input-family clauses for every supplied
four-position subset. It retains all the same primary and auxiliary values:
there are no new variables or reconstructed assignments. The baseline
circuit alone is a sufficient premise, so all earlier packet assignments
also retain these clauses.

The candidate [emitter](../../../code/P_6_3/endpoint_plane_tail_support.py)
chooses every four-element subset of tail positions 4 through 13 in each
input family. There are 2 * choose(10,4) = 420 clauses, each with eight
distinct negative zero literals, for 3,360 literals and zero new variables.
Each clause is a direct instance of the checked four-position statement;
the selected four-evaluation normalization is not a premise. The family
forbids four inactive tail positions, equivalently requiring at least seven
active tail positions in each input family.

The independent [literal auditor](../../../code/P_6_3/audit_endpoint_plane_tail_support.py)
checks the complete ordered literal list at both supported starting variable
counts and all 1,024 possible endpoint-inactive tail masks. Its rerun passed;
the authenticated output is recorded in the verification manifest. The
generator defaults to unapproved; Root's completed approval is recorded in
the verification manifest and the separately authenticated production packet.
No pending large compact-support or same-color certificate is used by this proof.

All six printed theorem dependency lists in the original successful kernel
check contain only `propext`, `Classical.choice`, and `Quot.sound`.
The matching analytic argument is
[proof.md](../../../proofs/P_6_3/endpoint_plane_tail_support/proof.md).

[Complete.lean](Complete.lean) gives the explicit full five-packet equivalence.
It states that an exact ordinary formula of some length r <= 14 exists for
all independent degree-below-six polynomial inputs if and only if there exist
primary trits and the same previously used pair, term, sum-state, evaluation,
ordering, and lexicographic auxiliary values satisfying the baseline `Circuit`
and all five families: `ProjectiveNormalization.Packet`,
`FourEvaluation.Packet`, `Lex.Packet`, `PointCardinality.Packet`, and
`EndpointTailSupport.Packet`.

`joint_circuit_exists_iff` drops the endpoint clauses in one direction; in the
other it applies `circuit_satisfies_packet` to the identical existing model.
`ordinary_polynomial_bound_iff_joint` composes this iff with the frozen
[monomial-input completion](../monomial_input_tail_support/Complete.lean).
Its two finite-subset premises are deliberately independent: every member of
each coordinate's `pointSubsets` list must have cardinality nine, and every
member of `endpointSubsets` must have cardinality four. The theorem does not
identify these lists. The existing point-family literal audit authenticates
its nine-position generated families; the endpoint literal audit above
authenticates all four-element tail subsets. Adding the 420 necessary
endpoint clauses allocates zero variables and preserves the entire existing
assignment, including every auxiliary of all four preceding packets.
