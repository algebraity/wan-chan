# Disjoint pieces of an actual saved-graph interval

For each case index `i`, retain the original literal branch lookup, original
row predicate, exact active and partial block sizes, parent-binding equalities,
bounded depth-zero and zero-span root, full root stabilizer, and original
256-entry labelled representative weight array. Accepted rows and these root
conditions imply that no arbitrary linear coefficient map satisfies the
necessary graph condition for this weight function. This is the same
[accepted-case exclusion](../../../lean/P_6_2/output_graph_branch_cover_verification/case_exclusion_semantics.md)
used by the [whole interval argument](proof.md).

For group `g`, put `lo = 64*g` and `hi = min(64*(g+1), 2431)`. For each natural
`p < 8`, define the piece

    lo + 8*p ≤ i < min(lo + 8*(p+1), hi).

These pieces are disjoint: the upper bound of one is at most the lower bound
of the next. Their union is `[lo, hi)`, since dividing `i-lo` by eight selects
exactly its containing piece. The last group has `lo = 2368`, `hi = 2431`;
its last piece is `[2424, 2431)`, with seven cases. Thus every required case,
including the final one, occurs exactly once.

Proving the original exclusion for each case in these pieces proves precisely
the same conjunction as proving the whole interval at once. A `SplitCase####`
namespace changes only a declaration's name. It does not change any literal
record, coefficient label, Boolean predicate, root premise or quantified
linear map. Imports of cases outside the piece are irrelevant to this
conjunction; all imports required by its actual case bodies remain.

After all eight pieces have their original case exclusions, each leaf of the
actual-getter interval dispatch proves its exact natural case index, invokes
the corresponding `SplitCase####.no_ordered_weight_graph`, and uses the same
[representative getter transport](../../../lean/P_6_2/saved_graph_case_dispatch/Base.lean).
The result is `SavedGraphsExcludedOn lo hi`, with no extra row or graph
argument. It applies to every linear coefficient map while keeping all labels
fixed. Exclusions for all 38 group intervals then imply the complete
`FinalCodeCover.SavedGraphsExcluded` field.

The checked source and accepted object for each piece, its before-compilation
project inputs, and the exact actual-getter compilation are separate evidence.
A prepared source or an accepted proper subset of pieces does not establish
the whole interval. Complete raw acceptance and the final code-cover
composition remain separate requirements for the ordinary rank conclusion.
