# Normalize the thirteen syndrome columns to fourteen finite families

Status: complete analytic normalization of the necessary original thirteen-coordinate output code. Exhaustive finite family coverage, transport data and failed graph embeddings are separate verification requirements. This result alone gives no rank bound.

Use the [uncompressed graph-code bridge](../prefix_refined_output_code_bridge/proof.md). It supplies an injective map \(\phi:F_2^8\to F_2^{13}\), an eight-dimensional code \(C=\operatorname{range}\phi\), and a surjective syndrome map \(\sigma:F_2^{13}\to F_2^5\) with kernel \(C\). Every nonzero label \(q\) obeys \(\operatorname{wt}(\phi(q))\geq L_q\). All thirteen syndrome columns \(h_s=\sigma(e_s)\) are nonzero, and they span \(F_2^5\).

For a nonzero syndrome point \(p\), let \(c_p\) be its multiplicity among the thirteen columns. Thus \(\sum_pc_p=13\), and \(\{p:c_p>0\}\) spans the five-dimensional syndrome space. No assumption about nonzero or distinct generator rows is made. Repeated output rows and syndrome coloops remain allowed.

We use the following literal finite properties of the unchanged lower table, verified by the certificates of the [twelve-row support analysis](../output_profile_twelve_distinct_rows/proof.md):

* \(B_2=\{q\ne0:L_q\leq2\}=\{1,73,146,170,219,255\}\). It spans dimension five and has exactly one binary line, \(\{73,146,219\}\). Write \(S_2=\operatorname{span}\{73,146\}\).
* \(B_3=\{q\ne0:L_q\leq3\}\) has 26 points. Every coset of the span of any two distinct \(B_2\) labels contains at most three \(B_3\) labels.
* Every coset of \(S_2\) other than \(S_2\) itself contains at most one \(B_3\) label.
* For every actual parity covector \(r\in F_2^8\), at most sixteen \(q\in B_3\) satisfy \(r\cdot q=1\). This includes \(r=0\), whose odd slice is empty.

Every use below is an exact finite-table statement, to be linked to checked literal field data by formal verification. No outside code bound is used.

## Multiplicity bounds

Whenever two column positions \(i,j\) have the same syndrome, the weight-two vector \(e_i+e_j\) belongs to \(C\). It has a unique nonzero label under \(\phi^{-1}\), and that label belongs to \(B_2\). The inverse is linear on \(C\), so distinct words have distinct labels and actual codeword relations become the same label relations.

No multiplicity can be at least four. For four positions in one class, the six distinct pair words yield six distinct \(B_2\) labels. Each of the four triples of positions gives a different binary line among those labels, because its three pair words sum to zero. This contradicts the unique line in \(B_2\).

There can be at most one class of multiplicity three. A three-position class contributes its three pair labels, which form a line. Two disjoint three-position classes would give disjoint pair-word sets and therefore two different label lines. Again \(B_2\) has only one line.

If there is no class of multiplicity three, there are at most five classes of multiplicity two. Choose one pair word from each doubled class. These words are independent because their actual coordinate supports are pairwise disjoint: a coordinate in one pair detects that pair's coefficient in any relation. Their labels are likewise independent. Six such labels cannot belong to the five-dimensional span of \(B_2\).

If there is a class of multiplicity three, it contributes three distinct pair labels, and every doubled class contributes one further distinct pair label. Since \(|B_2|=6\), the number of doubled classes is at most three.

Call points with multiplicity at least two heavy. Every other occupied point is a singleton. Thus either there are \(d=0,\ldots,5\) doubled classes and no triple, or there is one distinguished triple and \(d=0,\ldots,3\) doubled classes.

## Restrictions on occupied sums

The sum of any two distinct heavy points cannot be occupied. Suppose heavy points \(p,q\) and their distinct nonzero sum \(p+q\) all occur. Choose two positions from each of the first two classes and one from the sum class. The four resulting weight-three words have syndrome zero, so belong to \(C\), and their labels lie in \(B_3\).

Their differences are the two within-class pair words. Those words have disjoint supports and are independent, and their labels are two distinct \(B_2\) points. Hence the four weight-three labels form one complete four-point affine coset of their two-dimensional span. Its \(B_3\) intersection would have size four, contrary to the finite bound three. This proves the heavy sum restriction.

There is a stronger restriction when \(p\) is the triple point. No other occupied point \(q\) can have \(p+q\) also occupied. Select one fixed position from each of the \(q\) and \(p+q\) classes and each of the three positions in the triple class in turn. The three resulting weight-three codewords have three distinct \(B_3\) labels. Their differences are the three within-triple pair words; their labels form the unique \(B_2\) line and hence span \(S_2\).

These three labels lie in one coset of \(S_2\) outside \(S_2\) itself. To see it is outside, the corresponding two-dimensional within-triple codeword space consists only of zero and the three pair words supported in the triple class. A chosen weight-three word has its two additional nonzero coordinates outside that class. It cannot belong to that space. The coset therefore has three \(B_3\) points despite the bound one, a contradiction.

## At most sixteen weight-three words

With no zero syndrome columns, a weight-three vector belongs to \(C\) exactly when its three distinct column positions have three distinct syndrome points \(p,q,p+q\). Repeating a syndrome in two positions leaves the third nonzero syndrome uncancelled. Thus the exact number of weight-three codewords is

\[
\sum_{p<q<p+q}c_pc_qc_{p+q},
\]

where the order uses the actual integer masks, and each binary line is counted once.

Every such word has a unique label in \(B_3\). Set \(r=\sum_{s=0}^{12}x_s\), using the actual generator rows from \(\phi\). The parity of \(\operatorname{wt}(\phi(q))\) is \(r\cdot q\). Every weight-three label therefore belongs to the odd slice of \(B_3\) for this \(r\). The finite odd-slice bound proves

\[
\sum_{p<q<p+q}c_pc_qc_{p+q}\leq16.
\]

This proof includes the possibility \(r=0\), in which case there are no odd-weight codewords.

## All heavy shapes

The heavy points are nonzero, distinct and sum-free by the occupied-sum restriction. With one to three heavy points they must be independent, since the only possible relation among three distinct nonzero binary vectors is a forbidden three-point line.

Four heavy points have rank four or rank three. In the latter case their unique dependence uses all four points, because relations of size two or three are impossible. They can consequently be mapped by an invertible syndrome change to \(1,2,4,7\).

Five heavy points have rank five or rank four. Rank at most three is impossible: a sum-free subset \(A\) of a three-dimensional binary space has size at most four. Indeed, for any \(a\in A\), the subsets \(A\) and \(a+A\) are disjoint by sum-freeness, and both have size \(|A|\), so \(2|A|\leq8\). The same argument excludes still smaller ambient rank for five points. At rank four the relation space has dimension one, and its unique nonzero relation has size four or five. These give respectively one four-point circuit plus an independent fifth point, or one five-point circuit. All these shapes admit actual basis extensions to invertible transformations of \(F_2^5\).

If one heavy point is distinguished as the triple, the same argument applies to at most four heavy points, with its distinction retained. In the four-point circuit case choose the distinguished point and two doubled points as the three basis vectors; the remaining doubled point is their sum. This gives the listed distinguished circuit shape.

Consequently, after an invertible syndrome coordinate change, every multiset lies in one of these fourteen families. Masks below refer to the actual five syndrome coordinates.

| Family | Triple point | Doubled points | Heavy rank |
| --- | --- | --- | --- |
| Projective | none | none | 0 |
| Double 1 | none | 1 | 1 |
| Double 2 | none | 1,2 | 2 |
| Double 3 | none | 1,2,4 | 3 |
| Double 4 independent | none | 1,2,4,8 | 4 |
| Double 4 circuit | none | 1,2,4,7 | 3 |
| Double 5 independent | none | 1,2,4,8,16 | 5 |
| Double 5 circuit 5 | none | 1,2,4,8,15 | 4 |
| Double 5 circuit 4 | none | 1,2,4,7,8 | 4 |
| Triple 0 | 1 | none | 1 |
| Triple 1 | 1 | 2 | 2 |
| Triple 2 | 1 | 2,4 | 3 |
| Triple 3 independent | 1 | 2,4,8 | 4 |
| Triple 3 circuit | 1 | 2,4,7 | 3 |

For a repeated family with heavy rank \(r\), its heavy span is the first \(r\) coordinate directions. The full syndrome support spans dimension five, so extend a basis of that heavy span to a syndrome basis using occupied singleton points. Any point outside the heavy span must be a singleton, because all heavy points are already inside it. Choose the coordinate extension so the singleton set contains \(2^r,\ldots,2^4\). For the projective family choose any five occupied independent points as the five unit singleton points.

## Exact finite normalized domain

In each family, let \(D\) be its literal doubled-point set, \(p\) its triple point if present, and \(H\) their union. The remaining singleton set \(S\) has cardinality

\[
|S|=13-2|D|-3[p\text{ exists}].
\]

It excludes zero, every heavy point and every sum of two distinct heavy points. It contains the fixed complement-unit points just constructed. It satisfies the triple occupied-sum exclusion when a triple is present, and the displayed weighted triangle count at most sixteen. In the projective family it is a thirteen-element subset of the nonzero syndrome space containing all five unit points and with triangle count at most sixteen.

This is a finite necessary domain: enumerate the remaining singleton positions with exactly the stated cardinality among all other actual points, retain these explicitly proved predicates, and keep every survivor. A coordinate permutation fixing the literal heavy multiplicities may then replace a singleton set by the minimum of its finitely many images. Every survivor has such a minimum and an invertible transport to it. Canonicalization need not identify every equivalent set.

Finally, checked forest edges between retained normalized sets can further transport each vertex to any selected representative in its component. Each edge must provide an invertible actual five-by-five map preserving the heavy multiplicities and carrying the literal singleton set to the next. Compose those maps or their checked inverses along a forest path; repeated columns of each syndrome class then match through an actual permutation of the thirteen coordinate positions. It is unnecessary to prove that the forest components are the exact linear-equivalence orbits: explicit transport coverage of every normalized vertex to a checked failed representative suffices, and duplicated orbits are harmless.

The complete finite proof must still authenticate the exhaustive normalized singleton list, every actual transport, all representative H/G/kernel bindings and every failed graph tree. This analytic normalization supplies the exhaustive family reductions and necessary predicates that its checker may use. It does not assume a native census, forest count or failed-embedding outcome is already a theorem.
