# Release verification of ordinary rank fifteen for P_6(3)

The public [Complete.lean](Complete.lean) gives a closed proof that the ordinary
tensor rank of full polynomial multiplication over F3, with input degrees below
six, is fifteen. The final theorem has no finite-certificate or lower-bound
premise. This addendum records the independent release check of the unchanged
public sources; [the analytic release review](../../../proofs/P_6_3/rank_15_certification/analytic_release_review.md)
explains the mathematical argument and reconciles earlier pending notes.

## The mathematical object and ordinary rank

[Polynomial.lean](../encoding_semantics/Polynomial.lean) uses `F3 = ZMod 3`,
`VecIn = Fin 6 → F3` and `VecOut = Fin 11 → F3`. Its coordinate equivalences
identify these spaces with genuine polynomials of degree below six and eleven.
The coefficient tensor is one precisely when the ordinary natural equality
`i + j = k` holds. Its product is therefore genuine untruncated polynomial
multiplication, retaining every output degree zero through ten.

`coefficientExact u v w` quantifies over all 396 tensor coefficients. First and
second covectors `u` and `v` are independently arbitrary; output vectors `w`
are arbitrary. Each rank term evaluates one linear form from each input and
multiplies their values by its output vector. The
[linear-functional completeness proof](../encoding_semantics/LinearForms.lean)
represents every actual input linear functional by such a coordinate covector.
The polynomial coordinate equivalences transfer that representation to actual
bounded-degree polynomials. `genuine_polynomial_iff` proves both directions
between these coefficient formulas and equality with genuine multiplication
on every pair of inputs.

Zero and repeated terms are allowed. [ZeroPadding.lean](../encoding_semantics/ZeroPadding.lean)
extends every formula of length at most fourteen, including length zero, to
fourteen positions. The concluding lower-bound theorem thus covers every
ordinary formula length. The frozen
[fifteen-term witness](../rank_15_upper_bound/Witness.lean) supplies the upper
bound, checking actual F3 coefficient identities and genuine products.

## Discharged finite premises

[Conditional.lean](Conditional.lean) isolates seven exact sorted-table
interfaces, all original compact kernel support and annihilation facts, and
the complete same-color pair obstruction. The final public `no_fourteen`
instantiates every one with a named unconditional theorem.

| Required fact | Closed public dependency |
| --- | --- |
| All 364 normalized nonzero rows, actual row/digit links, classification and evaluation recovery | [FiniteChecks.lean](../sorted_factor_classification/FiniteChecks.lean) |
| All 364 original five-vector kernel supports and actual annihilation identities | [Hyperplanes.lean](../compact_support_averaging_lower_bound/Hyperplanes.lean) |
| All required distinct same-color nonevaluation pairs | [CompleteSupport.lean](../same_color_support_rank_15/CompleteSupport.lean) |
| Every original pair record and actual field annihilation | [PairChecks.lean](../natural_pair_annihilation_check/PairChecks.lean) |
| Exact full original pair-key scope, with 16,218 records | [FiniteKeys.lean](../pair_key_scope/FiniteKeys.lean) |
| All 492 original seed support bounds | [SeedSupport.lean](../same_color_support_rank_15/SeedSupport.lean) |
| Actual product transports and output left inverses | [CompactTransportChecks.lean](../natural_product_transport_check/CompactTransportChecks.lean) |

The support proof counts first-input terms active on an explicit input list.
Representatives supply actual minor inverses and support bounds. Source images
are proved to be linear combinations of the target lists, so activity on the
source image implies activity on the target. Exact averaging bounds then give
support thirteen for nonevaluation row kernels and twelve for evaluation row
kernels; the same-color witnesses give support thirteen on a list annihilated
by both specified rows. Natural mod-three finite checks are connected to
actual F3 identities by the checked matrix-cast soundness lemmas.

The bounded finite leaves cover the complete original domains. Whole-record
cache equalities and predicate equalities transfer those checks back to the
original guarded getters. Padding at the end of a block adds redundant checks.
Exact structural pair-key equality supplies a bounded original witness for
every requested pair. Certificate generation, numerical reload programs and
literature assertions supply no proof premise.

The checked [shape existence theorem](../four_evaluation_product_normalization/Shape.lean)
turns any hypothetical fourteen-term formula into an exact formula with
nonzero projectively normalized first rows. Any zero-input contribution is
replaced by nonzero input rows and a zero output, preserving the product.
There is no minimum-length hypothesis. Consequently every position belongs to
one of the eight actual classes. Kernel support excludes two occurrences of
a nonevaluation row and three of an evaluation row. The complete same-color
pair obstruction also excludes two distinct rows of one nonevaluation color.
The capacities are therefore `1,1,1,1,2,2,2,2`, whose sum is twelve. Fourteen
positions cannot satisfy them. This closes `NoFourteen` internally.

The separately rechecked
[factor-class endpoint](../factor_class_capacity/Complete.lean) proves the
same actual capacities, classifier agreement, and extension of every old
six-packet model by assigning only the 112 fresh Boolean labels. Its
ordinary-polynomial/joint-model equivalence retains exactly the original
generator interfaces for nine-position monomial subsets and four-position
endpoint subsets. Agent 1's literal calibration and clausal replay document
the executable instantiation of those interfaces.

## Complete source, object and kernel checks

The [initial isolated audit](release_verification.json) completed on
2026-10-11 at 12:55:53 UTC. The joint import closure of the rank and factor-class
endpoints contains 431 public repository sources; the rank endpoint alone
contains 416. Every source and compiled object is hash authenticated. The
initial audit reused 420 successful current source/object records and freshly
compiled eleven semantic, index and endpoint modules. The formerly unaudited
pair `FiniteIndices.lean` was freshly checked. Both endpoint object hashes
equal their earlier successful object hashes. Every source and object was
unchanged throughout the check. All 468 public P_6_3 Lean sources were scanned
for admissions, custom axioms and native decision shortcuts, with no matches.

The [followup audit](release_followup_verification.json) binds the final
verifier version and another successful authentication of all 431 imports and
the eleven fresh interface/endpoint checks. It also preserves an optional
`leanchecker --fresh` attempt on a scratch helper importing both endpoints.
That attempt broadened rechecking to all safe, nonpartial declarations in the
imported mathlib environment. After all required checks had passed and no
integrity mismatch remained, Agent 1 requested stopping that optional work.
It received SIGTERM after 548.8 seconds, with exit code -15. Its result is
explicitly **STOPPED_INCONCLUSIVE** and supplies no rank evidence. The
wrapper's raw nonzero status is retained separately from the passed required
components. No interrupted kernel replay is described as successful.

The optional check uses the same Lean kernel implementation as compilation.
The completed release evidence consists of the successful prior numerical
kernel checks, their complete current source/object authentication, fresh
semantic/endpoint compilations, exact type and axiom inspection, and Agent 1's
separate Boolean compiler and RAM certificate checks. All 431 sources and
objects were reauthenticated again at release after stopping the optional
process; no mismatch or mutation was found.

Both checks use Lean 4.34.1, commit
`5045d0056413266e57c625dcd7c365b10e377c52`, and mathlib revision
`d13f23b723b8a846827a245b89c10fc7d3f11612`. All five final rank axiom reports
contain only `propext`, `Classical.choice` and `Quot.sound`. The class endpoint's
six axiom reports have that same standard scope. Earlier generic interfaces
remain conditional in their own theorem types; the final public endpoint
supplies their actual finite premises explicitly.

The separate [endpoint type inspection](endpoint_types_verification.json)
freshly imports the isolated closure and records the exact final theorem
types and `NoFourteen` definition. Its diagnostic source, consisting solely
of imports and inspection commands, is included in that compact record. In
particular, `Complete.no_fourteen` takes no argument supplying `NoFourteen` or
a finite support certificate; the two exact-rank specifications are closed.

The initial audit binds the verifier before its kernel-replay option was
added. It is preserved as historical evidence. The followup audit binds the
final verifier version and unchanged mathematical sources and objects.
Existing frozen manifests and semantic files remain unchanged.

## Reproduction and certificate boundary

From the repository root, rerun the complete authenticated closure check and
fresh endpoint checks with a new scratch audit:

```sh
python code/P_6_3/verify_rank15_release.py \
  --output .work/agent3/P_6_3_release/reproduced_verification.json
```

The [verifier](../../../code/P_6_3/verify_rank15_release.py) provides `--fresh`
to compile every repository source without cached object reuse. Add that
option, and optionally a new `--build` path inside `.work`, to reconstruct the
whole proof build. The pinned Lean and mathlib installations and original
successful audit objects are scratch prerequisites for the default cached
check. `--kernel-replay` requests the optional broader same-kernel environment
replay. All mathematical source files are public repository artifacts.

The ordinary rank-fifteen conclusion is a closed Lean theorem. Search start
and stop observations, CNF variable and clause counts, literal numbering,
inline checking and independent RAM clausal replay are recorded separately
by Agent 1. This semantic audit asserts no terminal event for the earlier
portfolio. Historical pending proof notes and old running statuses retain
their timestamps; current release conclusions are recorded in the new result.
