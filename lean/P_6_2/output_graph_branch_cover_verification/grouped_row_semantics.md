# Grouped acceptance of the original branch predicates

Each `GroupedCase####` namespace defines the actual `BranchLookup` from the
case's original node count, row getter and labelled weight getter. Its
`rows_checked` theorem accepts `rowCheck caseLookup i` for every bounded row
index. Its four root theorems prove the original root index is in range, has
depth zero and span index zero, and retains all six output symmetries.

A group contains 64 consecutive cases, except for the final group of 63.
Grouping changes only how the same proof declarations share imports. It does
not change `rowCheck`, `blockCheck`, the saved rows or their coefficient labels.
Already accepted whole-case proofs can supply `rows_checked` directly. Other
cases use the accepted original lookup and available original block proofs,
then decide each remaining original block predicate in the ordinary Lean
kernel. Exact block sizes, the complete bounded dispatcher and all five
parent getter bindings imply universal row acceptance, including every
partial final block. The transfer is explained in
[payload_row_semantics.md](payload_row_semantics.md).

`no_embedding` applies [CaseExclusion.lean](CaseExclusion.lean) to that universal
row acceptance and the checked root. The shared actual descriptor, transition,
span and stabilizer meanings are supplied by the unconditional
[AcceptedCaseSemantics.lean](AcceptedCaseSemantics.lean). The conclusion excludes
every necessary **linear** map from the eight-dimensional coefficient space
into the eleven-dimensional output space, with the actual case weight
function. It has no remaining branch-data acceptance premise.

`no_ordered_weight_graph` uses an exact equality between the case weight
array and the representative's ordered-weight array at address
`(caseIndex / 16, caseIndex % 16)`. Every coefficient index below 256 is bound
without relabeling. The argument is the one formalized in
[CaseWeightBindings.lean](CaseWeightBindings.lean).

The scoped publication records enumerate the accepted groups and cases.
They authenticate each current source and retained object, preserve the
checked source bytes, and retain the source and object commitments of the
regular immutable imported objects prepared before compilation. The earlier
group-two pilot is separately rechecked with these explicit commitments;
its original accepted compiler record is preserved. Complete recursive import
authentication is recorded separately.

The [320-case scoped record](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_kernel_000320.json)
covers groups 0, 1, 2, 3 and 10: cases 0–255 and 640–703, with 206,609
original rows. It contains 536 accepted compiler records and 2,638 unique
imported source/object commitments. All 3,425 original blocks are covered:
191 cases reuse complete accepted row proofs, case 110 reuses 288 accepted
blocks and checks its remaining 16, and groups 2 and 10 freshly accept their
93 and 158 blocks. These scopes are disjoint and account for every bounded
case and row in the checkpoint.

The [complete 2,643-source import audit](../../../results/P_6_2/output_graph_branch_cover_verification/grouped_rows_formal_000320.json)
authenticates the full recursive mathematical dependency closure of these
five group theorems. Every accepted source/object pair is tied to the current
source and an immutable compiler record; no additional fresh compilation was
needed for this closure because all its exact inputs had already passed.

To obtain exclusion for the generator's actual natural weights, the accepted
representative getter and
[SavedGraphJoin.lean](../prefix_refined_output_code_obstruction/SavedGraphJoin.lean)
must also be supplied. These bounded group conclusions are not acceptance
of the entire 2,431-case census. The full raw cover, direct transports and
all true-weight graph exclusions must still instantiate
[FinalCodeCover.Certificate](../final_code_cover_composition/Complete.lean)
before the conditional ordinary lower bound can be released unconditionally.
