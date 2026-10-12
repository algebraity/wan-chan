# Verify cached prefix masks through shorter prefixes

This proof supplements the [branch-cover theorem](proof.md). It allows a checker to use cached projected-span and stabilizer masks without recomputing all prefix combinations at every node. Literal masks and shorter-prefix witnesses still require verification. It changes no candidate predicate.

For a node with actual prefix `a_0,...,a_(d-1)`, its projected-span set is

\[
D=\left\{\sum_{i<d}q_i\pi(a_i):q\in F_2^d\right\}.
\]

Its stabilizer set is the subset of the six checked group maps fixing every `a_i` in that prefix. At depth zero these sets are `{0}` and the whole group. Appending an actual image `v` gives the exact recurrences

\[
D'=D\cup(D+\pi(v)),\qquad
G'=G\cap\{g:g(v)=v\}.
\]

The first identity splits binary coefficient vectors according to their last coefficient. The second restates pointwise fixation of the extended prefix. Both hold even if projected images are dependent or the prefix violates a color inequality.

Suppose every node stores candidate masks for these two sets. Each depth-zero node is checked against the displayed initial values. Every positive-depth node has a checked witness to some node whose depth is one lower, whose actual prefix is its exact old prefix, and whose stored masks satisfy the two displayed recurrences with its exact appended image. This shorter-prefix witness need not be an admissible search edge, nor be unique.

Induction on depth proves that the stored masks of every node have the actual meanings above. The depth-zero step is the initial check. At positive depth, the shorter-prefix witness has the correct meanings by induction; the exact prefix and recurrence checks then give the node's meanings. This proof avoids proving reachability, indegrees or forest properties. A depth decrease, rather than a certificate-index ordering, supplies the induction.

Consequently the original local survivor predicate may use these cached masks: a candidate is dependent exactly when its quotient lies in the cached projected span, and precisely the cached stabilizer maps supply its symmetry inequalities. The existing generic postorder branch-cover proof then applies unchanged. No independently trusted mask or native membership test is introduced.

An alternative checker may certify the recurrences only along all saved search edges and establish the initial values at the chosen root. In that case mask meanings follow along a hypothetical embedding's path, which is enough for a path-based root contradiction. It must explicitly use that path-based theorem; it cannot assume meanings at every disconnected stored node. The all-node shorter-prefix witnesses above instead establish the existing universal local-cover interface directly.

For a 256-bit projected mask, the first recurrence is the union of the mask and its XOR-index translate by the eight-bit quotient. The six-bit stabilizer recurrence is an intersection with the checked point-fixation mask. Proved bitset membership and XOR-translation lemmas therefore turn both identities into exact finite numerical equalities. The source prefix images remain those decoded from the original packed prefix; auxiliary mask caching never replaces that binding.
