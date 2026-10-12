# Authenticate shared local branch-cover descriptors

This is an additive verification theorem for the [finite branch-cover proof](proof.md). It permits checking a repeated local mask computation once, followed by exact inexpensive bindings for every node. A descriptor index or a native hash alone is not a proof: every semantic binding below remains required. No candidate condition or tensor constraint is added.

Use the actual packed covector space, saved lower colors `R`, representative weights `w`, group maps and node-prefix meanings from the generic branch-cover theorem. The [cached-mask theorem](cached_masks.md) supplies the exact projected-span and stabilizer meanings along a hypothetical embedding's path from the checked root.

## A descriptor's checked predicate

A local descriptor contains:

* A projected-span pool index and a six-bit stabilizer mask.
* A natural basis bound `b`.
* An ordered finite array of pairs `(u,r)`, where `u` is an actual packed eleven-bit field vector and `r` a natural bound.
* An ordered array of actual packed child candidates.

Its pool's full dependency mask contains all eight adjustment fibers over the projected span. Every pool mask must have its authenticated point-membership meaning. Each included stabilizer bit refers to the corresponding checked group map. Let `K` be the set represented by the child-candidate array.

The descriptor survivor set consists of the actual candidates `v` outside the evaluation subspace satisfying

\[
R(v)\leq b,
\quad\pi(v)\text{ outside the indicated projected span},
\quad v\leq g(v)\text{ for every indicated stabilizer map},
\]

and, for every stored pair `(u,r)`,

\[
R(u+v)\leq r.
\]

The addition is actual field addition, represented by XOR. The descriptor check is the exact finite inclusion of this survivor set in `K`, using authenticated color, dependency, normalization and translated-color masks. The corresponding bitset equality is `survivors AND complement(K) = 0`.

Checking this predicate once for each literal descriptor proves its inclusion independent of any node depth, packed prefix, case index or child certificate index. These node-specific details do not occur in the mask calculation.

## Every node must bind to its descriptor

For a node of depth `d` and prefix `a`, reconstruct its actual selected domain-mask array `q_0,...,q_(t-1)`. Check each `q_i<2^d`. Its interpreted semantic test set is the finite set of those masks. Reordering the array changes no test-set membership; any binding to a frozen source array must still compare the same set.

The node's descriptor reference is accepted only with all these bindings:

1. The descriptor's span pool index and stabilizer mask equal the node's cached values.
2. Its basis bound is exactly `w(2^d)`.
3. Its query array is exactly the array, in the saved selected-mask order,

\[
\left(A(q_i),\ w(2^d+q_i)\right)_{i<t},
\qquad A(q)=\sum_{j<d}q_j a_j.
\]

4. Its child-candidate array is exactly the projection to candidate values of the node's actual saved child edges.
5. Every actual edge has an earlier bounded child index, depth `d+1` and precisely the node's extended actual prefix with its stated candidate image. The cached-state transition references must also match that same parent span, candidate quotient and child span, and give the checked stabilizer recurrence.

The actual prefix comes from decoding the node's packed prefix. Neither a descriptor nor a cached mask replaces its binding. The scalar query reconstruction uses at most the previous eight basis images, and its bounds are actual entries of the authenticated case-weight array. Exact array equality avoids a kernel sorting algorithm or an existential lookup over the descriptor table.

A source exporter may sort the query pairs and correspondingly reorder the selected-mask array. It must perform the same permutation on both. This is sound because the semantic test set is unchanged. The checker must authenticate the actual reconstructed pairs in that saved order; a claimed sorting or a source hash cannot replace this equality.

## Conditional local completeness

Suppose a node has the correct cached span and stabilizer meanings and an actual candidate satisfies its semantic survivor predicate. Its outside-subspace and basis-color properties satisfy the descriptor's first requirements. Cache equality and membership soundness give the descriptor's independence and normalization requirements.

For each descriptor query, binding 3 gives a selected domain mask `q_i` in the node's test set and with `q_i<2^d`. Its semantic selected-color inequality is therefore exactly

\[
R(A(q_i)+v)\leq w(2^d+q_i).
\]

This is the descriptor query inequality. Thus the candidate belongs to the descriptor survivor set. The already checked descriptor inclusion puts it in `K`. Binding 4 then supplies an actual saved edge with that candidate. Binding 5 gives precisely the earlier child and exact extended prefix needed by the generic postorder theorem.

This proves conditional local coverage for every authenticated row. The root initializes its cached meanings, and the checked edge recurrences preserve them. The conditional strong-induction theorem consequently excludes a normalized embedding at the root. The same actual descriptor may be used by any number of rows or cases; each use independently supplies its own correct prefix, weights and child indices.

Descriptor records need not be distinct, minimal or exact equivalence classes. Sharing is only an evaluation optimization. Extra conservative child candidates are allowed only when the node's actual child-array binding supplies their edges. Merely checking a descriptor while accepting an unauthenticated per-node reference would not prove coverage.

The original exhaustive trees and selected-color certificates remain unchanged independent evidence. Literal descriptor checks, every node binding and the generic conditional completeness theorem must all be formally accepted before this optimization participates in a rank lower bound.
