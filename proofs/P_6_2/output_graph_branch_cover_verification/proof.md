# Verify failed graph trees by finite branch covers

This is a generic completeness theorem for the actual colored graph problem in the [graph-code bridge](../prefix_refined_output_code_bridge/proof.md). It permits smaller verification certificates without changing that problem or any frozen data. Its application requires checked literal masks, local covers and child-prefix bindings. The theorem alone asserts no tensor rank.

Let the eight-dimensional domain be represented by binary masks `0..255`, in the authenticated ordered domain basis of a representative code. Write `w(q)` for its actual thirteen-coordinate codeword weight. Let the eleven-dimensional output-covector space have packed masks `0..2047`, with quotient projection `pi(v) = v >> 3` and evaluation subspace `E = {0,...,7}`. Addition in both spaces is XOR. Let `R(v)` be the size of the authenticated actual inverse minor for every `v` outside `E`, and put `R(v)=0` on `E`.

Suppose the [six explicit maps](../output_graph_six_symmetry_normalization/proof.md) form a finite group `G` of linear isomorphisms, preserve `E`, induce quotient isomorphisms, and preserve all values of `R`. A necessary graph embedding is a linear map `F` whose quotient projection is invertible and for which

\[
R(F(q))\leq w(q)\qquad\text{for every }q.
\]

Its eight ordered basis images determine it. Postcomposition by every element of `G` preserves this necessary predicate. Choose the lexicographically least tuple of ordered basis images in its finite orbit. For each position `d`, every group element fixing the previous images pointwise then obeys

\[
F(2^d)\leq g(F(2^d)).
\]

Otherwise its orbit tuple would first decrease at position `d`. Thus every necessary embedding has one representative satisfying all these stabilizer inequalities simultaneously. Call such an embedding normalized. This normalization uses saved color invariance; it does not assume that the maps act on tensor formulas.

## A local cover needs only selected true color tests

A node has depth `d<8` and an ordered prefix `a_0,...,a_(d-1)` of packed images. Put

\[
A(q)=\sum_{i<d}q_i a_i,\qquad 0\leq q<2^d.
\]

The sum is actual field addition, hence XOR. Choose any finite set `T` of domain masks in `0..2^d-1`. Define the local survivor set `S` to consist of the candidates `v` satisfying all four conditions:

1. `v` is outside `E`, and `R(v) <= w(2^d)`.
2. For every checked group map fixing the prefix pointwise, `v <= g(v)`.
3. `pi(v)` is outside the span of the quotient images of the prefix.
4. For every `q` in `T`, `R(A(q) XOR v) <= w(2^d + q)`.

Every normalized necessary embedding extending this prefix has its next image in `S`. The first condition is its basis-vector inequality and quotient injectivity. The second is simultaneous orbit normalization. The third is quotient injectivity again. For the fourth, linearity gives

\[
F(2^d+q)=v+A(q),
\]

and its necessary color inequality applies. This reasoning does not require `T` to contain every earlier-domain mask. Fewer tests enlarge `S`, so using a selected subset cannot discard a necessary embedding.

The local cover obligation is that every candidate in `S` appears on at least one saved child edge, with that exact next image. Its child must have depth `d+1`, precisely the extended prefix, and an earlier certificate index. Extra edges, duplicated candidate edges, and extra local tests are unnecessary for completeness. The exact saved-tree verifier may check these stronger conditions independently, but the generic contradiction uses only survivor coverage and correct earlier child bindings.

No stored-prefix validity check is needed for this theorem either. A hypothetical embedding extending a prefix already guarantees all needed independence and color properties for that prefix. Invalid prefixes cannot acquire a hypothetical extension merely because a cheaper checker omits a redundant prefix-validity check.

## Induction proves exclusion

Consider a finite array of nodes, all with depth less than eight, whose child indices are strictly smaller than the parent. Suppose every node has a checked local cover and every saved edge has the stated correct child depth and extended prefix.

Strong induction on the certificate index proves that no node prefix extends to a normalized necessary embedding. For a node, suppose such an embedding existed and take its actual next image `v`. The preceding argument puts `v` in its survivor set. The local cover supplies an earlier child with that image and exactly the extended prefix. The same full normalized embedding extends that child, contradicting its induction hypothesis.

At depth seven, survivor coverage cannot supply a child: a correct child would have forbidden depth eight. Consequently a checked depth-seven node has an empty survivor set. This is precisely the base case expressed by the same local-cover obligation; there is no unverified terminal failure assumption.

A checked root of depth zero and empty prefix therefore excludes every normalized necessary embedding. Orbit normalization then excludes every necessary embedding. The argument is unchanged if the array is a directed acyclic graph rather than a tree. Reachability and indegree checks are unnecessary: the induction verifies every referenced earlier node.

## Exact finite masks express the local obligations

Represent a subset of the 2,048 packed words by its literal 2,048-bit membership mask. All mask operations below mean actual finite-set intersection or union. Their Boolean or natural-word implementation must be proved to have these membership meanings.

For a bound `b`, let

\[
C_b=\{v:R(v)\leq b\}.
\]

For a packed word `a`, its XOR translate is

\[
\tau_a(C_b)=\{v:R(v\mathbin{\mathrm{xor}}a)\leq b\}.
\]

These translated masks depend only on the small authenticated color table. Let `N_g={v:v<=g(v)}`. A node's normalization mask is the intersection of `N_g` for the maps fixing its actual prefix. Let `I` contain exactly the candidates whose quotient lies outside the prefix's projected span. Then its survivor mask is exactly

\[
S=(E^c\cap C_{w(2^d)})\cap I\cap
\bigcap_{g\text{ fixing the prefix}}N_g\cap
\bigcap_{q\in T}\tau_{A(q)}(C_{w(2^d+q)}).
\]

The child-image mask `K` is the union of the singleton masks of all saved edge candidates. Survivor coverage is the one finite equality

\[
S\cap K^c=\varnothing.
\]

Thus each node can be checked by intersections of authenticated masks and a final inclusion test. The set equation has the same semantic force as testing all candidates separately. Bounds above the largest saved minor size use the full mask, and the low evaluation-subspace entries use the explicit convention `R=0`; no unchecked rank computation appears.

An exporter may select `T` by taking, for each candidate missing from the child set, a color-violating earlier-domain mask, after removing candidates already excluded by the first three conditions. The union of those witness masks is sufficient. It may then shrink that union if the displayed survivor inclusion remains true. Neither witness selection nor a greedy optimization is trusted: the final mask inclusion verifies completeness directly. The unchanged original exhaustive trees remain separate reproducible evidence.

## Scope of the complete lower-bound application

For the [complete obstruction](../prefix_refined_output_code_obstruction/proof.md), this theorem is one obligation in the full chain. The original full labelled bounds `wt(phi(q)) >= L_q`, rather than only minimum weight two, establish the heavy-family reductions. Exhaustive coverage must then transport every allowed normalized singleton set to an authenticated representative. Its generator and domain basis must reconstruct `w` exactly, and its actual inverse minors must supply the table `R`. The finite group and its quotient/color preservation must also be checked. Only after these independent bindings and every local branch cover hold does root exclusion apply to every hypothesized formula.

Direct invertible transports from all normalized vertices to representative vertices can discharge the forest-coverage obligation without trusting a disjoint-set algorithm. Likewise, a finite raw-choice cover may provide either an actual coordinate permutation to a saved normalized vertex or a checked violation of a necessary predicate. It need not prove that any canonicalization finds a lexicographic minimum, or that the representatives are exact equivalence classes. These are witness-based versions of the same exhaustive transport coverage; they do not relax its domain.
