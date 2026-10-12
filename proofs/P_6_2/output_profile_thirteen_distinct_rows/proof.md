# All thirteen output-profile rows are distinct and nonzero

Status: complete analytic reduction with exhaustive finite cover and embedding-rejection certificates, corroborated by native verification. The generic bridges, complete finite cover and saved rejection checks require Lean kernel verification before certified use. This result does not exclude thirteen distinct rows and does not determine the tensor rank.

Consider thirteen actual vectors \(x_s\in F_2^8\) satisfying every [quotient output-support inequality](../output_quotient_tail_support/proof.md). Write \(L_q\) for the unchanged saved lower number at each nonzero eight-bit mask, and \(B_j=\{q\ne0:L_q\leq j\}\). We prove that all thirteen vectors are nonzero and pairwise distinct.

The [generic code bridge](../output_profile_code_bridge/proof.md) compresses the distinct nonzero rows to an \(m\)-by-eight injective code map, with positive integer multiplicities totaling at most thirteen, and supplies a surjective syndrome map to \(F_2^{m-8}\) whose kernel is exactly the code image. It also proves the exact natural-number weighted codeword count and the invertible label-embedding implication. These statements apply with zero or repeated profile rows permitted.

## The smaller cases and the remaining twelve-row model

The [twelve-distinct-row proof](../output_profile_twelve_distinct_rows/proof.md) excludes every \(m\leq11\), using its complete actual-mask coset certificate. Its small-case argument is as follows: singleton syndromes are nonzero, singleton classes have size at most three and at most one class has size three, because the six weight-two labels contain just one binary line. A zero-dimensional quotient admits no singletons; a one-dimensional quotient cannot hold the five required singletons; a two-dimensional quotient forces sizes \(3,2,2\), whose six triple labels exceed the saved three-space coset bound. In a three-dimensional quotient, the nine required singletons either violate the doubled-class seven-point count or force sizes \(3,2,2,2\), whose 24 four-coordinate labels exceed the saved five-space coset bound. The linked proof provides each codeword and coset argument in full. Consequently only \(m=12\) remains to be excluded here.

For \(m=12\) the syndrome space is \(F_2^4\). There are exactly three families after the generic bridge's permitted normalizations:

* Twelve singleton compressed coordinates followed by one zero profile row; all four unit syndrome masks \(1,2,4,8\) occur among the singleton columns.
* Eleven singleton coordinates and one multiplicity-two coordinate whose syndrome is zero; again all four unit masks occur among singleton columns.
* Eleven singleton coordinates and one multiplicity-two coordinate whose syndrome is the unit mask one; the singleton columns include units \(2,4,8\).

In the last family, the nonzero weighted syndrome is extended to a basis using three singleton syndrome columns. This requires only that all compressed columns together span the surjective syndrome space; no rank-four assumption on the singleton columns alone is needed. A zero weighted syndrome is retained in the second family, with its multiplicity two. Every representative's syndrome matrix is certified to have rank four by an actual inverse minor.

Let \(c_p\) count the singleton columns at each nonzero syndrome mask \(p=1,\ldots,15\). Their total is twelve in the first family and eleven in the other two. The following necessary restrictions are exhaustive prerequisites, rather than assumptions about a particular representative.

## Necessary restrictions on the singleton masses

The allowed weight-two labels are exactly

\[
 B_2=\{1,73,146,170,219,255\}.
\]

Their only three-point line is \(\{73,146,219\}\). As in the smaller-case proof, \(0\leq c_p\leq3\) and at most one \(c_p\) equals three. Let \(D\) be the set of masks with \(c_p=2\), and \(T\) the set with \(c_p>0\).

If there is no size-three class, there are at most five size-two classes. Choose the pair coordinate vector from each such class. They have disjoint supports, hence are linearly independent: a relation's coefficient at either coordinate of a given pair is that pair's coefficient. Their unique label preimages are therefore independent vectors in \(B_2\). The span of \(B_2\) has dimension five, with basis \(73,146,1,170,255\): the saved actual-mask span has 32 elements, and \(219=73+146\). Thus six doubled classes are impossible. The restriction is a rank argument; the mere count of six allowed labels would not exclude six independent pairs.

If there is a size-three class, its three pair labels already occupy the unique line. Each further doubled class contributes a new distinct pair label, so \(3+|D|\leq6\) and \(|D|\leq3\).

Two classes of size at least two cannot have their syndrome sum in \(T\). Otherwise choose two members in each and one member from the completing class. Their four triple-coordinate codewords give four distinct weight-three labels in one coset of the span of the first two classes' distinct weight-two labels. The saved pair-span coset bound is at most three. If a size-three class occurs at \(p\), no two other occupied masks can be \(q,p+q\): choosing all three members of the size-three class and fixed members of those other two classes gives three weight-three labels in an outside coset of \(\operatorname{span}\{73,146\}\), whose saved bound is one. These facts are proved with the actual coordinate supports in the linked smaller-case result.

There is also a necessary count of weight-three codewords. Let

\[
 t(c)=\sum_{\substack{a<b<d\\a+b=d}}c_ac_bc_d.
\]

In the twelve-singleton family this is exactly the number of weight-three codewords: a syndrome-zero triple must use three distinct nonzero syndrome classes, and each line contributes its product of class sizes. In the weighted families, a weight-three word is either such a triple, or the multiplicity-two coordinate together with one singleton of the same syndrome. Thus the exact count is \(t(c)+c_z\) when the weighted syndrome \(z\ne0\), and \(t(c)\) when \(z=0\).

Every actual weight-three label \(q\) lies in \(B_3\) and satisfies

\[
 q\cdot P=1,\qquad P=\sum_{s=0}^{12}x_s,
\]

because its weight is odd. The [classification certificate](classification.json) checks all 256 actual parity masks \(P\), including zero, and every intersection \(\{q\in B_3:q\cdot P=1\}\) has size at most sixteen. Consequently the preceding exact weight-three count must be at most sixteen. This step uses actual field parity, but retains the integer multiplicity in the weight calculation.

## Complete normalized coverage

Encode the fifteen masses by the base-four integer

\[
 C(c)=\sum_{p=1}^{15}c_p4^{p-1}.
\]

After the unit-syndrome normalization, permute the four quotient basis units and choose the smallest such integer in the first two families. In the third family, retain unit one and permute only units \(2,4,8\), again choosing the minimum. These are invertible syndrome-coordinate transformations preserving all addition, mass, weighted-syndrome and weight-three restrictions. The groups have respectively 24, 24 and six permutations.

The finite covered domain is precisely every such canonical normalized mass vector satisfying the preceding restrictions. It is generated completely by these alternatives:

1. No size-three class: choose \(d=0,\ldots,5\) doubled masks; choose the remaining singleton masks so that the required total is twelve or eleven; require disjoint supports, the occupied unit masks, all forbidden-line predicates, the weight-three bound and the canonical-permutation predicate.
2. One size-three class: choose its mask and \(d=0,\ldots,3\) doubled masks; choose the remaining singleton masks for the required total; impose the same predicates, including the extra line restriction through the triple class.

Every mass vector obeying the necessary restrictions has exactly one of these forms, so this enumeration loses no case. It need not characterize sufficient conditions for an actual profile; permissive extra cases are harmless. [verify.py](verify.py) regenerates this domain directly and compares the exact sorted set with every saved cover entry. The three domains have 898, 1,024 and 7,484 entries, totaling 9,406.

For each covered mass word, the certificate gives one of 547 representative codes and an invertible four-coordinate syndrome map, together with its inverse, transporting the representative masses to that covered word. The maps in the third family fix unit one. Direct actual bit-vector multiplication checks both inverse identities and the mass transport. The transported lists of syndrome columns agree up to a common coordinate permutation; in a weighted family the last weighted coordinate remains distinguished. Applying that permutation gives identical kernels and identical weighted codeword counts. Thus every possible normalized twelve-row model is represented.

Each representative supplies its actual four-by-twelve parity matrix \(H\), eight kernel-generator columns \(G\), an invertible four-by-four minor of \(H\), and an identity eight-by-eight minor of \(G\). The saved field checks establish \(HG=0\), rank four of \(H\), and rank eight of \(G\). Hence the generator image is exactly the eight-dimensional syndrome kernel, as required by the generic bridge. The thirteen representative profile rows are the twelve generator rows followed by zero in the unweighted family, or the eleven singleton rows followed by two copies of the weighted row. No family removes its zero syndrome or changes the natural weight of a duplicated row. Twelve representatives have fewer than twelve distinct nonzero compressed rows; these conservative extra cases are retained and their embeddings are independently excluded along with all other cases.

## Exhaustive rejection of every label embedding

The generic bridge says that a satisfying profile in a representative case supplies an invertible linear map \(A:F_2^8\to F_2^8\) with

\[
 w_G(q)\geq L_{Aq}\qquad(q\ne0),
\]

where \(w_G\) is the actual weight among that representative's thirteen rows. Each case records an eight-vector domain basis, with an actual inverse. The [saved embedding trees](embedding_trees.txt) record a complete rejection of all possible images of that basis. Their version and fields are specified here so their correctness does not rely on trusting the search that produced them.

The file contains 547 cases in certificate order. A case gives its representative identifier, root index, actual thirteen rows, all 256 domain vectors in basis-expansion order and their actual weights. Each node gives a depth \(d\leq7\), a packed list of \(d\) eight-bit basis images, and its child edges. A child edge's low eight bits are the next image mask; its remaining bits give the child node index. Nodes are in postorder, so every child index is smaller than its parent's. The root is the last node, with depth zero and empty prefix.

At a node, enumerate every candidate mask one through 255. A candidate is accepted precisely when it lies outside the span of the previous images and each newly formed linear combination satisfies its saved representative weight inequality. The full previous span and each new combination are actual bitwise XOR expansions. The node must have exactly one edge for every accepted candidate and no edge for a rejected candidate; its child must have exactly the extended prefix and next depth. No node of depth eight is permitted. The saved trees have 599,683 nodes and 599,136 edges.

Why these finite checks exclude an embedding is a direct induction. The images of the chosen domain basis under any invertible \(A\) form an independent sequence. At every prefix its next image passes the span test, and all its combinations pass the weight test by the displayed inequality. It therefore follows an existing exact child edge. After eight images it would require a depth-eight node, which is forbidden. The postorder index inequality makes the saved recursive argument well founded; a cycle cannot counterfeit a failed branch. Conversely no rejected candidate can be an image prefix of a valid embedding, because rejection witnesses dependence or an actual weight violation.

[check_embedding_trees.cpp](check_embedding_trees.cpp) verifies all 152,919,165 candidate choices in the saved trees, checks every child prefix and index, checks every domain-basis inverse expansion and checks every weight directly from the thirteen actual rows. The complete [verification script](verify.py) also binds those rows and bases to the representative \(H,G\) certificates, authenticates all source and tree hashes, and regenerates the complete normalized covered domain. These native checks corroborate the finite data; the corresponding generic and finite kernel checks remain required for certified use.

Thus every possible twelve-row compressed profile belongs to a covered code whose required invertible label embedding is excluded. Hence \(m=12\) is impossible. Together with the smaller-case theorem and \(m\leq13\), we obtain

\[
 \boxed{m=13.}
\]

Thirteen distinct nonzero row types in thirteen positions means that every profile row is nonzero and all rows are distinct. This is a necessary profile condition. The proof neither excludes the remaining thirteen-row models nor constructs a tensor formula from one.

## Consequence for the already sorted standalone profile

The [nonstrict sorted-profile comparator](../output_profile_row_sorting/proof.md) already fixes each adjacent comparison and its exact state \(p_0\) for equality of coordinates seven through one. Strict order can be imposed by the two clauses \(\neg p_0\lor\neg x_0\) and \(\neg p_0\lor y_0\) for each of the twelve adjacent pairs. If \(p_0\) is true, they give the strictly increasing last-bit pattern zero, one. If it is false, the old comparison is already strict at a higher coordinate. These 24 binary clauses use no new variables. Add one positive eight-bit clause excluding zero for each of the thirteen actual rows. The theorem makes all 37 clauses true in every old satisfying sorted assignment, preserving every old primary, evaluation and comparator state. Projection preserves the old clauses. This exact standalone extension has no new variables, 37 clauses and \(24\cdot2+13\cdot8=152\) signed literals.

This consequence applies to the already sorted standalone output profile. Its proof does not independently sort output rows in a full formula whose tails were sorted by input rows. In an unsorted profile the nonzero conclusion instead gives one positive eight-bit clause per row, while pairwise distinctness requires its own exact encoding. Any such application requires the full certified theorem and the corresponding literal binding.
