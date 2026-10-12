# A finite actual-contraction obstruction for thirteen tail slots

Status: complete analytic finite-certificate argument with independent native data and tree checks. Formal verification of the generic bridges, exhaustive cover and failed-embedding checker is pending. This document is not a released ordinary-rank result. No SAT refutation or outside rank theorem is a premise of this argument.

The assertion proved by the following certificate argument is that an exact three-evaluation-shaped sixteen-slot formula cannot exist for the full binary polynomial product. The already verified [seventeen-term upper witness](../rank_17_upper_bound/proof.md) would consequently give ordinary rank seventeen once all formal obligations in this finite lower-bound argument have been discharged.

## From a formula to the finite necessary domain

Assume an ordinary formula of length at most sixteen. Pad and apply the approved [three-evaluation normalization](../three_evaluation_product_normalization/proof.md). The [actual graph-code bridge](../prefix_refined_output_code_bridge/proof.md) constructs an injective linear map \(\phi:F_2^8\to F_2^{13}\), with every nonzero codeword of weight at least two, and a surjective syndrome map \(\sigma:F_2^{13}\to F_2^5\) with kernel \(\operatorname{range}\phi\). Its thirteen syndrome columns are nonzero and span \(F_2^5\).

The same bridge constructs a linear map \(P:F_2^8\to F_2^{11}\) of actual output covectors, with invertible quotient projection \(\pi P=\operatorname{id}\), and

\[
\operatorname{rank}M(P(q))\leq\operatorname{wt}(\phi(q))
\quad\text{for every }q.
\]

Here \(M(p)_{i,j}=p_{i+j}\) is the actual six-by-six Hankel contraction. These facts use the original thirteen slots, without a distinct or nonzero generator-row premise. Syndrome coloops, repeated syndrome columns and zero or repeated tail output rows are all retained.

The [fourteen-family syndrome normalization](../thirteen_syndrome_normalization/proof.md) proves the complete multiplicity and occupied-sum restrictions. It uses literal properties of the unchanged quotient lower table: six \(B_2\) points with one line and span dimension five; the two-point \(B_2\) coset bound for \(B_3\); the stronger outside-line-plane bound; and the maximum sixteen labels in an odd \(B_3\) slice. All these finite field statements are explicitly recalculated by [verify.py](verify.py) from the source table. They imply:

* Each syndrome multiplicity is at most three, with at most one triple.
* Without a triple there are at most five doubled classes; with a triple there are at most three.
* The sum of two distinct heavy points is unoccupied. If \(p\) is the triple point, \(q\) and \(p+q\) cannot both be occupied for any other \(q\).
* The exact weighted count of binary lines of occupied syndromes is at most sixteen.

The linked analytic normalization proves every heavy shape is one of the thirteen repeated families, or else all thirteen syndrome columns are distinct in the projective family. An actual syndrome basis extension places the heavy points in their literal canonical shape and supplies occupied singleton complement-unit points. This handles every spanning syndrome configuration, including those with coloops.

## Exhaustive singleton sets and explicit transports

The [classification certificate](classification.json) gives the complete finite normalized singleton sets, forest transports and actual representative codes. For a repeated family its literal heavy rank, doubled-point set and optional triple point are fixed as in the normalization proof. The singleton set has cardinality \(13-2d-3t\), excludes zero, heavy points and sums of two heavy points, contains all required complement-unit singleton points, and obeys the triple and weighted-line restrictions above. The projective family consists of thirteen distinct nonzero points containing all five units, with at most sixteen binary lines.

Enumerate all remaining singleton choices with exactly the required cardinality. Retain every choice satisfying those predicates. Replace a choice by the least of its images under the coordinate permutations preserving its heavy multiplicities. These permutations preserve the necessary predicates and required unit set, so every allowed choice has an allowed canonical image. The certificate contains every such canonical survivor. The independent finite-domain regeneration supplied in this directory checks the complete lists against this definition, rather than trusting a census total or a claimed equivalence classification.

The literal census is:

| Family | Normalized singleton sets | Failed representatives |
| --- | --- | --- |
| Projective | 15031 | 111 |
| Double 1 | 30493 | 461 |
| Double 2 | 16244 | 666 |
| Double 3 | 3363 | 428 |
| Double 4 independent | 334 | 134 |
| Double 4 circuit | 195 | 29 |
| Double 5 independent | 18 | 18 |
| Double 5 circuit 5 | 13 | 3 |
| Double 5 circuit 4 | 43 | 15 |
| Triple 0 | 1520 | 48 |
| Triple 1 | 2788 | 182 |
| Triple 2 | 1228 | 224 |
| Triple 3 independent | 191 | 97 |
| Triple 3 circuit | 63 | 15 |
| Total | 71524 | 2431 |

Each of the 69,093 saved forest edges gives five actual basis images defining an invertible syndrome map. The edge preserves the doubled-point set and distinguished triple point and maps its literal singleton set exactly to the target set. Finite field reconstruction checks all 32 point images, including invertibility. Following edges or their inverses transports every normalized vertex to one listed representative. The number of edges equals the number of vertices minus the number of forest components, and the actual component representatives are reconstructed from the edges.

Exact orbit classification is unnecessary. Different forest components may be equivalent; all their representatives are checked. The relevant fact is that every normalized vertex is explicitly transported to some failed representative. Repeated syndrome coordinates within each class then match by an actual common permutation of the thirteen code positions.

## Actual representative code bindings

For every representative, the certificate gives its thirteen syndrome columns, the five-by-thirteen actual binary check matrix \(H\), eight thirteen-coordinate kernel generators, their thirteen eight-bit generator rows, an actual domain basis and all 256 ordered codeword weights.

The check matrix has an explicit identity minor: its selected five columns are the five actual unit syndromes. It therefore has rank five. The eight kernel generators have an explicit identity minor on their selected free coordinates, so their map \(\psi:F_2^8\to F_2^{13}\) has rank eight. Every actual binary entry of \(H\psi\) is zero. Rank-nullity then gives \(\operatorname{range}\psi=\ker H\). The saved output rows are reconstructed directly from the generator bits.

The saved domain basis has exactly 256 distinct linear combinations, so it is an actual basis of \(F_2^8\). Each ordered weight is recalculated by counting the thirteen actual row dot products at the corresponding actual combination. No distinct or nonzero generator-row assertion is used: conservative representatives with repeated or zero rows remain included.

The generic graph bridge now transports the hypothesized formula through the syndrome map and common coordinate permutation to this literal code. It produces a linear embedding \(F:F_2^8\to F_2^{11}\) whose quotient projection is invertible and whose actual contraction ranks obey the saved representative codeword weights.

## Actual lower colors and six-map normalization

The [complete contraction certificate](../complete_prefix_conditional_output_support/certificate.json) supplies an actual invertible minor for every one of the 2,040 covectors outside the evaluation subspace. Encode those covectors by packed words \(v=(q\ll3)\mathbin{\mathrm{or}}t\), as in the graph bridge. Let \(R(v)\) be its saved minor size. Actual matrix reconstruction and two-order inverse identities prove \(R(v)\leq\operatorname{rank}M(v)\). Hence the formula's embedding satisfies

\[
R(F(a))\leq\operatorname{wt}(\psi(a))
\quad\text{for every }a.
\]

For the zero input both sides are zero; every other embedding image has nonzero quotient because the quotient projection is invertible. Thus every relevant nonzero image is covered by the 2,040 literal records. No exact native rank value or rank upper bound from the minor table is needed.

The [six-map symmetry normalization](../output_graph_six_symmetry_normalization/proof.md) provides an explicit group of six actual packed linear maps. They preserve the evaluation subspace, induce invertible quotient maps and preserve every saved lower color. Postcomposition therefore preserves this necessary embedding predicate. Choose the lexicographically least ordered basis-image tuple in its finite group orbit. At depth \(d\), its next image cannot be decreased by any listed map fixing its previous basis images pointwise.

The failed trees use precisely this normalization. A candidate is omitted for symmetry only when one of the six checked maps fixes every previous actual image and decreases that candidate. The linked proof establishes that every necessary embedding has an orbit representative avoiding all such omissions.

## Exhaustive failed trees

The [tree certificate](embedding_trees.txt) contains one complete postorder tree for each of the 2,431 representative codes. Its source table and group are authenticated by the classification hashes. The header is `TanukiPrefixRefinedGraphTrees1`. Each case records its index, key, node count and root, followed by its thirteen actual generator rows, all 256 domain combinations and all actual weights.

A node records a depth \(d<8\), its packed prefix and its ordered child edges. Each basis image occupies eleven bits of the prefix, starting with the first image in the low eleven bits. An edge is \((\operatorname{childIndex}\ll11)\mathbin{\mathrm{or}}\operatorname{candidate}\). Child indices are strictly earlier than their parent, and every child has depth \(d+1\) and exactly that extended prefix. Each root has depth zero and empty prefix.

For a depth \(d\), precompute every actual candidate outside the evaluation subspace with \(R(v)\leq w(2^d)\). This list is complete: omitted candidates already violate the required bound for the new domain basis vector itself. The checker then tests every candidate in that list. It rejects a candidate only if:

1. It violates the proved six-map stabilizer normalization.
2. Its quotient projection belongs to the projected span of previous images.
3. Some newly determined span image has saved lower color greater than that actual domain vector's saved codeword weight.

Every other candidate must have exactly its correct child. Extra or missing edges are forbidden. The checker validates the original domain change as a binary linear bijection and recalculates every weight directly from the thirteen rows. It checks the projected independence and lower-color predicates of every stored prefix and forbids depth-eight success nodes.

Induction from a hypothetical normalized embedding at the root proves the tree excludes it. Its next actual image is in the complete permitted list. It passes the stabilizer rule by normalization, projected independence by quotient invertibility, and every saved-color inequality by the necessary graph predicate. Thus it must follow a child with its exact extended prefix. Repeating through eight domain basis images would require a successful depth-eight node, which the complete certificate has none. Therefore no necessary graph embedding exists for any listed representative.

The saved certificate has 4,435,396 nodes and 4,432,965 edges. Its separate native saved-tree checker verifies 548,734,312 permitted candidates. These counts describe the literal certificate; correctness comes from every branch condition and child, not the totals. [check_embedding_trees.cpp](check_embedding_trees.cpp) contains no matrix-rank or inversion routine and imports no search generator. [verify.py](verify.py) reconstructs all saved syndrome, kernel, weight, domain and forest bindings and supplies exact certificate-derived table and input data to that checker. The independent finite-domain regeneration additionally verifies exhaustive normalized-set coverage; that is a separate obligation from validating the saved sets.

## Contradiction and remaining formal scope

The hypothetical ordinary formula yields an original thirteen-coordinate code and graph embedding. The complete analytic syndrome normalization reaches one of the fourteen necessary finite families. Exhaustive normalized-set coverage and explicit forest transports reach a listed representative. Actual code bindings transport the graph embedding to it. The six-map orbit normalization retains a necessary embedding. Its complete failed tree excludes that embedding. This is the required contradiction.

The finite-certificate argument consequently excludes ordinary formulas of length at most sixteen if all these bridges and certificate checks are accepted. Together with the separate seventeen-term witness it gives the intended ordinary full-product rank result. Release requires formal verification of the original code and actual graph semantics, the full heavy-family reduction, exhaustive normalized-domain coverage, all transports and generator bindings, the saved inverse-minor meanings, finite-group orbit normalization and the complete postorder checker. Native agreement and independent review are corroboration, not substitutes for those outstanding formal obligations.

