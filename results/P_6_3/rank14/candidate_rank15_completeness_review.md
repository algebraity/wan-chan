# Independent mathematical-completeness review of the candidate ordinary-rank-15 route

Reviewed 2026-10-11, Agent 4. Read-only review; no compiler, solver or old native audit was rerun. The numerical audit files cited below were already retained and were checked against their declared scopes. This report supplies no search-packet approval.

**Conclusion:** the current same-color route is a complete finite-certificate mathematical argument. I found no unresolved inference requiring a new mathematical argument. The candidate is still not kernel closed: several substantial, explicitly quantified finite obligations and the final tensor-specific capacity composition remain to be proved in Lean. A native certificate or typed-data elaboration is not substituted for those obligations, and this report does not declare rank fifteen.

## Exact object and existence scope

The actual tensor is [full polynomial multiplication](../../../lean/P_6_3/encoding_semantics/Polynomial.lean) over F3 on degree-below-six inputs, with output coefficients of degrees zero through ten. Every bound concerns ordinary formulas with independent first and second input covectors and arbitrary eleven-coordinate outputs. The checked polynomial semantics and padding bridge reduce an arbitrary hypothetical ordinary formula of length at most fourteen to length fourteen.

The [checked four-evaluation shape-existence theorem](../../../lean/P_6_3/four_evaluation_product_normalization/semantics.md) produces an exact length-fourteen formula whose input rows are nonzero and projectively normalized. Its cleanup replaces any zero input contribution by `(e5,e5,0)`, then applies independent scalar compensation. It does not assume a lower bound or minimum-length formula. Zero outputs and repeated product matrices remain allowed. The four selected product pairs happen to use equal rows; the tail slots remain separately quantified. The candidate obstruction uses only the resulting nonzero normalized first rows, so no additional relation between the slots or selected-output shape is needed.

This normalizer is important to the simpler final counting interface: an arbitrary zero first row would belong to none of the eight classes. The proof does not silently classify zero rows. It explicitly transforms a hypothetical formula first. A different route can exclude zero summands through the full hyperplane average, but that extra 363-incidence argument is unnecessary here.

## Sufficiency of the finite support data

For any explicit input list, support means the number of positions whose first covector is nonzero on at least one listed vector. The following chain establishes all required support premises.

1. Every nonzero polynomial gives an injective six-dimensional contraction; this yields point support at least six. An independent plane has four projective directions, each requiring six active terms, and a nonzero restricted covector activates three directions. Thus plane support is at least eight, with zero restrictions contributing zero. A right inverse of an actual product minor gives the second bound `q`, so an actual input-left-inverse witness and product-minor-right-inverse witness give `max(8,q)` support.
2. The new plane cover supplies those witnesses for 526 representatives, the actual output-compensated product transports, and source-image-in-target inclusions for every one of the original 946 compact and 10,706 same-color target indices. The inclusion direction is `P source[a] = sum_b W[a,b] target[b]`, so image support is at most target support. The separately checked numeric dominance therefore inherits every original assigned plane bound. No original target inverse identity is needed by this replacement route.
3. The compact nine-seed argument uses the actual canonical thirteen-plane and forty-three-space families. Their caps are twelve and thirty-nine, including zero restricted functionals. Actual nested embeddings identify every referenced plane with its embedded list. Their strict integer sums establish support thirteen for the eight nonevaluation seeds and twelve for the evaluation seed.
4. The complete compact 364-record cover supplies a transported seed annihilated by each normalized nonzero ambient row. The standard explicit kernel-list identity writes every annihilated image vector as a linear combination of that row's kernel basis. Thus the 360 nonevaluation row kernels have support at least thirteen and the four evaluation row kernels have support at least twelve. The native cover verifies the full normalized-row list, rather than relying on an orbit catalog.
5. For the same-color route, the D-family alignment proves the original coordinate plane embeddings are the canonical thirteen-plane family in identical order. The new three-cover selects 1,510 original source indices. Each source has its thirteen actual plane embeddings and a sum strictly exceeding `12*(lower-1)`. For all 13,800 original targets, a separately verified product transport, eighteen actual source-image-in-target field equations, and numeric lower dominance inherit the target's original support lower bound. It is unnecessary to kernel-check the unused target plane-reference embeddings in this route.
6. Each of the 492 original four-vector seeds has forty actual referenced three-list embeddings. The C alignment gives each coefficient family as `C_i = W_i K4_i` with an explicit member permutation (in this export identity). Activity on a C member implies activity on its corresponding K4 member. Thus canonical cap thirty-nine transfers to C without an inverse for W. Combining the inherited three bounds with the exact source embeddings and sums 471 through 476 gives every seed support at least thirteen, because every sum exceeds `39*12 = 468`.
7. For every unordered distinct pair of nonevaluation normalized rows of the same color, the pair table gives a seed and transport and explicitly verifies both rows annihilate all four transformed source vectors. The source support thirteen transports by the exact product identity and output left inverse. Two occurrence positions would both be inactive, leaving at most twelve active positions among fourteen, a contradiction.

No step needs a standalone restricted-tensor rank, an equality with the common four-dimensional kernel, input-basis completeness, invertibility of an inclusion matrix, completeness of the ambient graph, or a literature theorem. Every threshold is a support statement about arbitrary full formulas. All compensation is over the actual field F3, retaining coefficients with value two.

## Classification and final contradiction

There are exactly 364 normalized nonzero six-coordinate first rows. The four evaluation words are `1,243,364,455`; word 455 is the highest-nonzero-trit-one representative of evaluation at two. The other 360 rows have colors zero through three. The actual complete row list and the classification predicates partition the normalized nonzero rows into eight classes.

An evaluation row can occur at most twice: three occurrence positions vanish on its kernel, leaving at most eleven active positions, contrary to support twelve. Any nonevaluation row occurs at most once by the analogous support-thirteen argument.

If two distinct positions have the same nonevaluation color, equal rows contradict that multiplicity-one bound; distinct rows contradict the actual pair witness. Thus every nonevaluation color class has at most one occurrence position. The four evaluation classes each have capacity two.

Every one of the fourteen positions belongs to exactly one of the eight classes after the checked nonzero normalization. The field-specific support statements consequently give the capacities needed by the already checked abstract fiber-counting theorem:

`14 = sum class sizes <= 4*1 + 4*2 = 12`.

This is sufficient to exclude every ordinary length-at-most-fourteen formula. Once the finite premises and composition are kernel closed, the separately checked literal fifteen-term ordinary upper witness gives exact rank fifteen. Neither an UNSAT result from the running CDCL portfolio nor a theorem that a graph has no five-clique is required by this analytic route.

## Native evidence reviewed

The retained exact compact audit checks all actual plane inverse witnesses, local embeddings/caps, all forty-eight product transforms and inverses, and every one of the 364 hyperplane cover records. Its nine seed sums are `[476,475,476,476,475,476,474,476,435]`, giving exactly the required eight support-thirteen seeds and one support-twelve seed.

The retained exact same-color audit binds numerical export SHA-256 `7faf39ea81b1db19a9a6db99e4963cf7f7ae1e77c8379551f612243090c385c4`. It checks all 10,706 actual plane witnesses, all 13,800 three-space embeddings and 27-functional caps, all 492 forty-member embeddings and 81-functional caps, and all product transports. Its complete normalized row scope is independently constructed from every projective point. The pair scope is the exact set of unordered distinct same-color nonevaluation pairs, of size 16,218. Every pair is present once and has the key `364*i+j`; both annihilations are checked on the actual transported source vectors. The 492 seed sums have distribution `{471:5,472:13,473:25,474:41,475:71,476:337}`. These checks collectively supply every numeric premise of the mathematical argument, but are not Lean theorems.

The new plane-cover, D-alignment and three-cover reload audits independently read the saved exports and check their exact original domains, coefficients, numerical comparisons and typed literal bindings. Their reload paths use no orbit enumeration or row reduction. This is evidence that the compression preserves the required statements. Source-word equality alone is still connected to the original actual field functions in the formal verification.

The proper coloring and old graph audit corroborate the pair scope; the current proof only needs the direct same-color witnesses. There is no unproved assertion that all possible factor pairs appear in a conservatively generated edge graph.

## Kernel boundary at review time

Checked components include the genuine full-polynomial semantics/padding, scalar and four-evaluation nonzero shape existence, generic support and averaging foundations, canonical activity caps, generic transported-inclusion and Nat/field matrix soundness, all forty-eight actual product transports and output left inverses, and conditional compact-seed and eight-class counting helpers.

The complete rank-fifteen chain remains pending because the new plane data are currently marked `LITERAL_DATA_EXPORT_FINITE_FIELD_CHECKS_PENDING`; D alignment is marked `LITERAL_D_ALIGNMENT_FIELD_SCOPE_PENDING`; compact assembly is a checked conditional interface; and factor-class capacity is marked `CHECKED_CONDITIONAL_INTERFACE`. The selected three-cover is a newly delivered finite export, not yet a closed public lower-bound theorem. Exact finite scope checks for representative inverse identities, all plane/three inclusions and dominance, selected nested source embeddings and thresholds, C alignment, all seed support conclusions, complete hyperplane and pair lookup scope, actual normalized F3/Trit classification, and final capacities/composition must still be authenticated and proved.

These are verification obligations for explicit finite claims already covered by native evidence. I found no additional logical or analytic assumption needed to make the inference valid. A mismatch in a future finite check would need correction before certification; pending status must remain visible. The current documentation's conditional final rank statement is appropriate, and no exact-rank declaration should precede that closure or a separately certified sound CDCL result.

## Local evidence and live status links

The mathematical argument reviewed is [same-color support rank fifteen](../../../proofs/P_6_3/same_color_support_rank_15/proof.md). The replacement scopes are documented in the [plane cover](../../../proofs/P_6_3/plane_support_orbit_cover/proof.md), [D-family alignment](../../../proofs/P_6_3/d_family_activity_alignment/proof.md), [three cover](../../../proofs/P_6_3/three_support_orbit_cover/proof.md), and [C-family cap-transfer argument](../../../proofs/P_6_3/activity_cap_transfer/proof.md). The native numerical scope refers to the [original compact certificate](../../../proofs/P_6_3/compact_support_averaging_lower_bound/certificate.json) and [original typed same-color export](../../../lean/P_6_3/same_color_support_rank_15/SameColorSupportData.lean). Retained native audit summaries and reviewed hashes are recorded in the [companion review record](candidate_rank15_completeness_review.json).

| Component | Review-time kernel boundary | Local evidence |
|---|---|---|
| Generic support/averaging and canonical caps | Checked | [Root support audit](generic_support_formal_verification.json), [canonical activity audit](../../../lean/P_6_3/compact_support_averaging_lower_bound/canonical_activity_verification.json) |
| All 48 actual product transports and output left inverses | Checked | [Root complete transport audit](all_transports_formal_verification.json) |
| Generic source-image-in-target implication | Checked conditional helper | [Root generic inclusion audit](plane_cover_generic_formal_verification.json) |
| 526 plane witnesses and both exact target covers | Finite field checks pending | [Plane-cover manifest](../../../lean/P_6_3/plane_support_orbit_cover/verification.json) |
| All 13,800 actual D field-family equalities | Finite field scope pending | [D-alignment manifest](../../../lean/P_6_3/d_family_activity_alignment/verification.json) |
| Selected three sources and all 13,800 targets | Newly delivered finite export; closure pending | [Complete three-cover proof](../../../proofs/P_6_3/three_support_orbit_cover/proof.md) |
| Compact nested assembly | Checked conditional helper; exact numerical scope pending | [Root seed helper audit](compact_seed_generic_formal_verification.json) |
| Exact 492-seed support and all same-color pair scopes | Pending | [Same-color analytic argument](../../../proofs/P_6_3/same_color_support_rank_15/proof.md) |
| Eight-class counting | Checked conditional helper; actual field capacities pending | [Root capacity helper audit](class_capacity_generic_formal_verification.json) |
| Literal ordinary upper fifteen | Checked independently | [Upper witness manifest](../../../lean/P_6_3/rank_15_upper_bound/verification.json) |

These entries describe the boundary at the review timestamp; the linked manifests may subsequently record completed checks. The separate [rank-fourteen search record](result.md) reports the running CDCL work. This analytic audit has no SAT/UNSAT event, CDCL variable count or clause count of its own.
