# Independent analytic release review for ordinary rank fifteen

Agent 2's mathematical review finds that the public [Complete.lean](../../../lean/P_6_3/rank_15_certification/Complete.lean) closes the ordinary tensor rank of full polynomial multiplication
\[
P_6(3):\mathbb F_3[x]_{<6}\times\mathbb F_3[x]_{<6}
\longrightarrow\mathbb F_3[x]_{<11}
\]
at **fifteen**. Its lower bound has no remaining finite-support hypothesis or external `NoFourteen` premise. The separate explicit upper witness gives the matching fifteen terms. Agent 3's [fresh isolated closure audit](../../../lean/P_6_3/rank_15_certification/release_verification.json) passed both endpoints, covering 431 dependencies with 420 authenticated cached modules and eleven fresh semantic/index/endpoint checks; the final `NoFourteen` and four rank statements use only standard axioms. Agent 1's final release record supplies the independent release evidence; this manual review corroborates the mathematics and does not replace those checks.

The earlier [analytic proof](proof.md) and [assembly note](final_assembly.md) describe the same argument at an earlier conditional stage. Their pending statuses are historical. This addendum reconciles them with the now present closed public modules while preserving existing source and artifact hashes. It makes no claim that an old running-search status is a terminal CDCL decision. Any final clausal decision and independent RAM replay have their own Agent 1 records.

## Ordinary rank and the actual product

Let \(F=\mathbb Z/3\mathbb Z\), \(V=F^6\), and \(W=F^{11}\). An ordinary formula of length \(r\) has independently arbitrary linear functionals \(\alpha_s,\beta_s:V\to F\) and output vectors \(c_s\in W\), with
\[
ab=\sum_{s\in\operatorname{Fin}(r)}\alpha_s(a)\beta_s(b)c_s.
\]
Every linear functional has coefficients \(u_s(i)=\alpha_s(e_i)\), since \(a=\sum_i a_i e_i\); [LinearForms.lean](../../../lean/P_6_3/encoding_semantics/LinearForms.lean) proves this unrestricted representation. Output coordinate completeness is the degree-less-than-eleven polynomial linear equivalence. Thus formulas in the theorem cover every ordinary rank-one summand. Equality of the two input factors is never assumed. Zero outputs and repeated or zero original factors are permitted.

[Polynomial.lean](../../../lean/P_6_3/encoding_semantics/Polynomial.lean) constructs actual polynomial subspaces with basis degrees zero through five and zero through ten. Every genuine product belongs to the latter subspace. Its tensor is exactly \(T(i,j,k)=[i+j=k]\), for \(0\le i,j<6\) and \(0\le k<11\). The coefficient formula is equivalent in both directions to equality in the actual polynomial ring. In particular, output degrees six through ten are retained. No quotient product or border-rank claim enters the result.

For every natural \(r\le14\), [ZeroPadding.lean](../../../lean/P_6_3/encoding_semantics/ZeroPadding.lean) appends \(14-r\) zero triples and preserves every coefficient identity. Its proof uses finite-sum splitting and includes \(r=0\). Consequently excluding an exact fourteen-slot formula excludes every shorter ordinary formula. The final arbitrary-length lower-bound theorem obtains \(r\le14\) from the negation of \(15\le r\), pads, and applies the closed fourteen-slot contradiction. It does not rely on a separately reported published lower bound fourteen.

## A valid normalized hypothetical formula

[Shape.lean](../../../lean/P_6_3/four_evaluation_product_normalization/Shape.lean) supplies a new exact fourteen-slot formula with nonzero, projectively normalized first and second rows. This is an existence construction applied after padding.

The construction successively inserts the four independent actual evaluation-product matrices at \(0,\infty,1,2\). For one insertion, contraction gives \(Q=\sum_s\lambda_s R_s\). Choosing an unselected position \(i\) with \(\lambda_i\ne0\), replacing \(R_i\) by \(Q\), and setting
\[
c'_i=\lambda_i^{-1}c_i,\qquad
c'_s=c_s-\lambda_s\lambda_i^{-1}c_i\quad(s\ne i)
\]
preserves every actual coefficient sum and every previously fixed evaluation row. Independence guarantees an eligible unselected position. Whole-triple swaps place the selected products without separating their independent factors.

Any remaining term with a zero input factor contributes zero and is replaced by \((e_5,e_5,0)\). The replacement preserves exactness and all selected evaluation values. Each nonzero input row is then independently scaled to make its highest nonzero coefficient one, with the inverse product of those scalars compensating its output. In \(F\), the nonzero scalars are their own inverses. Output zero is still allowed. The four selected rows remain fixed, including the normalized evaluation-at-two row \((2,1,2,1,2,1)\). This construction imposes no equality on the other first and second rows. Tail sorting and the Boolean comparator clauses are unnecessary for the direct lower-bound theorem.

## Actual support certificates and their complete scopes

For an explicit input list \(E\), support counts positions whose first covector is nonzero on some vector of \(E\). [Support.lean](../../../lean/P_6_3/compact_support_averaging_lower_bound/Support.lean) factors the actual product matrix through precisely these active positions. An explicitly checked right inverse of a product minor therefore proves a support lower bound. Multiplication by a nonzero input polynomial is injective, giving support at least six on each nonzero input. For an independent plane its four projective directions need six each, while one nonzero restricted functional is active on exactly three directions, giving plane support at least eight. Both zero restricted functionals and coefficient value two are handled.

[Averaging.lean](../../../lean/P_6_3/compact_support_averaging_lower_bound/Averaging.lean) sums termwise activity indicators. The actual canonical thirteen-plane family has cap twelve, and the forty-three-space family has cap thirty-nine; zero restricted functionals activate no member. All list embeddings are checked over \(F\), so the lower bounds of referenced lists apply to the embedded lists in the same formula. Strict integer thresholds, rather than a claim about a discovered subspace label, yield the next support bound.

The closed finite chain retains these complete scopes:

| Scope | Checked use in the final proof |
| --- | --- |
| 526 representative planes | Actual input independence and actual product-minor inverse equations |
| 48 transports | All 396 product coefficient equations per transform and actual output left inverses |
| 946 compact and 10,706 same-color target planes | Explicit transported-source inclusion in each original target and lower dominance |
| Nine compact seeds | All forty three-list and thirteen plane-list embeddings, activity caps and strict sums |
| 364 original compact rows | Transported-seed inclusion in the original five-vector list, lower comparisons and actual row annihilation |
| 1,510 selected original three-lists | All thirteen actual plane embeddings, cap twelve and strict sums |
| 13,800 original target three-lists | Actual source-image inclusion and original lower dominance |
| 492 original same-color seeds | All forty actual three-list embeddings, cap thirty-nine and strict sums |
| 16,218 original same-color pair records | Seed lower comparison and both rows' annihilation of all four transported seed vectors |

For transport, the actual identities are \((Pa)(Pb)=Q(ab)\) and \(JQ=I\). Apply an exact ordinary formula to \(Pa,Pb\) and compensate its outputs by \(J\). Its first support on a source list equals the original support on the image list. If that image is expressed as linear combinations of a target list, image support is at most target support. This is the direction used throughout. An input inverse or an inverse for the inclusion matrix is unnecessary for this implication.

[Hyperplanes.lean](../../../lean/P_6_3/compact_support_averaging_lower_bound/Hyperplanes.lean) consequently proves support at least thirteen for every original nonevaluation row's explicit five-vector list, and at least twelve for each evaluation row's list. It separately proves actual annihilation of those lists. The final contradiction needs these explicit lists; an additional kernel-spanning theorem is unnecessary. Its concrete conclusions concern every exact ordinary fourteen-term full formula, which is exactly the domain needed after padding.

[CompleteSupport.lean](../../../lean/P_6_3/same_color_support_rank_15/CompleteSupport.lean) supplies a support-thirteen four-vector list annihilated by every requested distinct same-color nonevaluation pair. [FiniteKeys.lean](../../../lean/P_6_3/pair_key_scope/FiniteKeys.lean) proves equality of the original key list with the full lexicographic required-pair list, so every such pair has an actual bounded original record. [PairChecks.lean](../../../lean/P_6_3/natural_pair_annihilation_check/PairChecks.lean) proves validity of every original record. The selected seed support and compensated product transport then give the required support obstruction. Runtime binary lookup, an ambient graph completeness theorem and clique enumeration are unused.

Natural modular checks are connected to the original actual field equations by proved cast lemmas. Chunked records are connected to their original records by equality of complete records, original array sizes, full flatten/take identities and guarded getter agreement. The proved original index scopes cover every required record. Repeated padded indices establish no missing case and occur only beyond the necessary domain. Unused target-plane inverse witnesses and unused target-three averaging fields are not premises: their support bounds are inherited through the checked representative covers.

## Classification and the contradiction

There are \((3^6-1)/2=364\) normalized nonzero rows, with scattered unsigned base-three words. [FiniteChecks.lean](../../../lean/P_6_3/sorted_factor_classification/FiniteChecks.lean) closes all seven actual sorted-table interfaces, including complete lookup on normalized words, original-index inverse, actual row links and lower comparisons. The evaluation words \(1,243,364,455\) have four separate labels \(4,5,6,7\); the original common evaluation sentinel is not used as a single class. The remaining 360 rows have four retained nonevaluation colors. Actual row equality and original-index bijectivity transfer the compact and same-color support statements to this sorted table.

In the normalized hypothetical formula, each evaluation row occurs at most twice: three distinct positions with that row would all be inactive on a support-twelve list, requiring \(12+3\le14\). Each nonevaluation row occurs at most once by the support-thirteen list. Two distinct rows with one nonevaluation color also cannot both occur: their pair witness has support thirteen and both positions are inactive, requiring \(13+2\le14\). Thus each of the four nonevaluation colors has capacity one and each evaluation singleton has capacity two. These eight disjoint fibers cover every one of the fourteen first rows, giving
\[
14\le1+1+1+1+2+2+2+2=12,
\]
a contradiction. [ClassificationSupport.lean](../../../lean/P_6_3/support_classification_capacity/ClassificationSupport.lean) proves this with finite position sets; repeated factors, arbitrary outputs and independent second factors remain in scope. [Complete.lean](../../../lean/P_6_3/rank_15_certification/Complete.lean) discharges every finite premise and proves `no_fourteen`, both arbitrary-length lower bounds, and both exact-fifteen specifications.

The upper half is [Witness.lean](../../../lean/P_6_3/rank_15_upper_bound/Witness.lean), which kernel-checks all 396 coefficients of fifteen literal terms and proves genuine products for all inputs. The equality of input rows in that particular upper witness is a property of the witness and supplies no lower-bound assumption. Together the upper and lower statements give ordinary tensor rank fifteen.

Agent 2 also freshly reran the independent compact certificate verifier and the exhaustive upper-witness verifier. The former passed all nine seeds, 946 original plane witnesses, incidence counts, 48 actual transforms and 364 hyperplane-cover rows. The latter passed all 396 coefficient identities, 242 interpolation inverse identities and all 531,441 actual ordered input pairs. [agent2_native_verification.json](agent2_native_verification.json) retains the exact commands, successful outputs and unchanged script/certificate hashes. The old compact verifier's final phrase “Pending Lean closure” is preserved as historical output; it does not override the later closed kernel theorem.

## Reconciliation of earlier proof statuses

Earlier files are preserved byte for byte because recorded constraint and verification manifests authenticate artifact hashes. A sentence saying that a fact is pending in one of those historical notes is superseded for the concrete scope named below, without promoting an unused alternative theorem or declaring a solver packet applied.

| Earlier proof or note | Current closed scope |
| --- | --- |
| [Projective normalization](../projective_factor_normalization/proof.md), [evaluation exchange](../evaluation_product_exchange/proof.md), [four-evaluation normalization](../four_evaluation_product_normalization/proof.md) | Actual formula-existence construction and exact baseline/prefix packet bridges are public and checked |
| [Tail sorting](../tail_sorting/proof.md), [monomial input support](../monomial_input_tail_support/proof.md), [endpoint-plane support](../endpoint_plane_tail_support/proof.md) | Their exact model-extension bridges and the six-packet ordinary-polynomial bridge are public and checked |
| [Nonzero input contraction](../nonzero_input_contraction_weights/proof.md) | The arbitrary-length actual field theorem is `Support.point_support`; a proposed all-projective-input Boolean packet is a separate unused interface |
| [Compact averaging](../compact_support_averaging_lower_bound/proof.md), [hyperplane inclusions](../compact_support_averaging_lower_bound/hyperplane_cover_inclusions.md) | All nine seeds and all 364 original support/annihilation statements needed by the fourteen-slot contradiction are closed |
| [Plane cover](../plane_support_orbit_cover/proof.md), [plane transport](../plane_support_transport_cover/proof.md), [three-list cover](../three_support_orbit_cover/proof.md) | All required actual original plane and three-list support bounds are closed through the explicit source covers |
| [Activity transfer](../activity_cap_transfer/proof.md), [activity permutation](../activity_cap_permutation/proof.md), [D-family alignment](../d_family_activity_alignment/proof.md) | Generic implications, original D-family equality/cap twelve, and all required C-family inclusions/cap thirty-nine are closed |
| [Natural transport](../natural_product_transport_check/proof.md), [natural pair checks](../natural_pair_annihilation_check/proof.md) | All 48 actual transforms and all 16,218 original pair-record validity predicates are closed |
| [Record chunking](../finite_certificate_chunking/proof.md), [payload appendix](../finite_certificate_chunking/payload_preservation.md) | All eight whole-record scope/getter equalities and the five original/cached predicate equalities are closed |
| [Pair scope](../pair_key_scope/proof.md), [pair support](../same_color_pair_support/proof.md), [same-color obstruction](../same_color_support_rank_15/proof.md) | Complete original key coverage, record validity, all 492 seed supports and the unconditional requested-pair support theorem are closed |
| [Sorted classification](../sorted_factor_classification/proof.md), [class-support implication](../support_classification_capacity/proof.md) | All seven concrete table interfaces and actual-row class capacities are closed |
| [Class capacity](../factor_class_capacity/proof.md), [joint extension](../factor_class_capacity/joint_extension_after_six.md), [concrete assembly](../factor_class_capacity/concrete_assembly.md) | Concrete six-packet-to-label extension and augmented-model impossibility are closed; executable packet approval, application and RAM replay retain their own Agent 1 records |
| [Adjacent-tail proof](../adjacent_tail_distinctness/proof.md) | Its six-packet closure remains checked; its historical statement that the rank-fifteen lower bound is pending is superseded by the final unconditional rank module |
| [Rank proof](proof.md), [final assembly](final_assembly.md) | `Complete.no_fourteen` and both exact ordinary/genuine polynomial rank-fifteen specifications are unconditional public theorem terms |

The larger [gcd support enumeration](../support_averaging_lower_bound/proof.md), [full graph route](../factor_compatibility_rank_15/proof.md), [two-extreme basis construction](../extreme_product_basis_normalization/proof.md), [weaker multiplicity proof](../projective_factor_multiplicity/proof.md), [complete fifteen-monomial-plane packet](../monomial_plane_support/proof.md) and [all-slot monomial packet](../monomial_slot_weights/proof.md) remain separate analytic or exploratory alternatives. Their unclosed proposed statements are not dependencies of the final rank theorem. The endpoint-plane specialization and actual input contraction facts used elsewhere have their own closed proofs. No global status reconciliation is used to assert that every proposed variant was formally checked.

## Prior standards and review boundary

The review read the analytic prose and all 21 proof-verifier Python files across the C_6_2, T_6_2 and P_6_3 proof trees, and inventoried/JSON-parsed the retained large certificates. The initial proof corpus comprised 118 source/data files: 72 Markdown files, 21 Python files and 25 JSON files. Two preexisting ignored bytecode-cache entries were excluded from that proof corpus. There is no P_6_2 proof tree. The [C_6_2 manual review](../../C_6_2/rank_12_lower_bound/agent2_review.md) establishes the precedent for full ordinary semantics, complete finite scopes and source/object authentication. The [T_6_2 certification](../../T_6_2/rank_14_certification/proof.md) explicitly distinguishes mathematical Lean bridges from an externally checked clausal refutation. Those boundaries are retained here.

This P_6_3 lower bound is an internal unconditional Lean proof, while any numeric CDCL/RUP replay is a separate implementation certificate. No outside publication, Python enumeration result, solver outcome, certificate generator, orbit catalog, row-reduction algorithm or custom lower-bound axiom is a correctness premise of `Complete.no_fourteen`. Only the standard Lean axioms reported in the exact final audit are accepted. Agent 1 remains responsible for solver start/stop observations, variables/clauses, independent RAM checking, and the final result record. No proof stream is written to disk, and no commit or push is performed.
