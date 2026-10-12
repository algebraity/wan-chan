# Code lemmas for the complete syndrome normalization

This is an additive proof decomposition of the [fourteen-family normalization](proof.md). It retains the original thirteen coordinate positions and its exact finite domain. In particular it makes no nonzero or distinct generator-row assumption. These lemmas do not conclude a tensor rank by themselves.

Let `V=F_2^8`, let `phi:V -> F_2^13` be linear and injective, and let `sigma:F_2^13 -> F_2^5` be surjective with kernel equal to the image of `phi`. Suppose every nonzero `q` satisfies `wt(phi(q)) >= L(q)`. This full labelled bound is required; minimum weight two alone is insufficient for the reductions below. Write `h_i=sigma(e_i)` and assume all thirteen `h_i` are nonzero.

Every codeword `z` in the kernel has a unique label `label(z)` with `phi(label(z))=z`. Injectivity and linearity prove that labels preserve addition. A nonzero codeword has a nonzero label. A codeword of weight at most `b` therefore has its label in `B_b={q != 0:L(q)<=b}`.

The finite facts required of the authenticated quotient lower table are precisely these:

1. `B_2={1,73,146,170,219,255}`. For distinct `a,b` in `B_2`, if `a+b` is also in `B_2`, the set `{a,b,a+b}` is `{73,146,219}`. Put `S_2={0,73,146,219}`.
2. For distinct `a,b` in `B_2` and every `x` in `V`, the four-point set `{x,x+a,x+b,x+a+b}` has at most three members in `B_3`.
3. If `x` is outside `S_2`, its coset `x+S_2` has at most one member in `B_3`.
4. For every `r` in `V`, at most sixteen `q` in `B_3` have `r dot q=1`.

All four are bounded statements on literal eight-bit field masks. They are recalculated by the unchanged obstruction verifier. A formal decomposition can verify them independently of the thirteen-column arguments.

## Within-class pair words

If `h_i=h_j` with `i!=j`, then `p_ij=e_i+e_j` has syndrome zero and weight two. Its label belongs to `B_2`. Distinct unordered pairs have distinct words, since their coordinate supports are exactly those pairs, and hence distinct labels.

For three distinct positions in one syndrome class,

\[
p_{ij}+p_{ik}=p_{jk}.
\]

Their three distinct labels therefore give the unique line `{73,146,219}`. Its four-point span maps under `phi` to exactly zero and these three pair words. This equality can be checked through its four explicit elements, without a general subspace-dimension argument.

There cannot be four positions in a class. For positions `i,j,k,l`, the triples `i,j,k` and `i,j,l` would both have the same unique label line. Applying `phi` would make their sets of three pair words equal. But `e_i+e_k` is in the first set and is in none of the second set, since its support contains `k`. This is a contradiction.

There cannot be two three-position classes either. Each would map the fixed label line to its three pair words. Those word sets have disjoint coordinate supports and cannot be equal.

With no triple class there are at most five doubled classes. Each doubled class contributes one distinct pair label in the six-element set `B_2`. If there were six such classes, their labels would exhaust `B_2`. In particular the three labels `73,146,219` would be labels of pair words from three different classes. Their sum is zero, so those three pair words would sum to zero. Their actual supports are disjoint and nonempty; a coordinate of the first pair is one in their sum, a contradiction. More than six classes already contradicts cardinality six. This proves the bound without needing a formal rank calculation for the span of `B_2`.

With one triple class and `d` doubled classes, that triple contributes three distinct pair labels and each double one further distinct label. Thus `3+d<=6` and `d<=3`.

## Heavy sums

Call an occupied point heavy if it has multiplicity two or three. Suppose distinct heavy points `p,q` and their sum `p+q` are all occupied. Choose two positions `i_0,i_1` in the first class, two `j_0,j_1` in the second, and one position `k` in the sum class. These five positions are distinct. The four codewords

\[
z_{ab}=e_{i_a}+e_{j_b}+e_k\qquad(a,b\in\{0,1\})
\]

all have syndrome zero and weight three. Their labels lie in `B_3`. Let `a` and `b` be the labels of the two within-class pair words. Those pair words have disjoint supports, so their labels are distinct nonzero members of `B_2`. Label additivity gives exactly

\[
\{\operatorname{label}(z_{00}),\operatorname{label}(z_{10}),
\operatorname{label}(z_{01}),\operatorname{label}(z_{11})\}
=\{x,x+a,x+b,x+a+b\}.
\]

The four codewords and labels are distinct. Finite fact 2 forbids these four members in `B_3`. Thus the sum of distinct heavy points is unoccupied. In particular the heavy set is sum-free.

Suppose `p` is the triple point, and another occupied point `q` has `p+q` also occupied. Choose fixed positions from those two other classes, and the three positions of the triple class in turn. This gives three distinct weight-three codewords. Their labels are in one coset of `S_2`, because their differences are the within-triple pair words. The coset lies outside `S_2`: each word has a nonzero coordinate outside the triple class, whereas every word in `phi(S_2)` is zero there. Finite fact 3 then contradicts three distinct members in `B_3`. This proves the stronger triple exclusion.

## Count actual coordinate triples

Let `Z` be the set of three-element subsets of the thirteen positions whose three syndrome columns sum to zero. Associate to such a subset its indicator vector. This is an injective map into the code, and its images have weight exactly three. Composing with `label` is still injective and sends every member into `B_3`.

Write the generator rows of `phi` as `x_i`, so `phi(q)_i=x_i dot q`, and put `r=sum_i x_i`. Then

\[
r\cdot q=\sum_i\phi(q)_i.
\]

For a weight-three codeword this sum is one in `F_2`. The label injection therefore sends `Z` into the odd slice of `B_3` for `r`. Finite fact 4 proves `|Z|<=16`.

This statement avoids a weighted-product counting lemma in the generic code layer. It is exactly the triangle test on thirteen literal syndrome columns used by the independent census. For a normalized multiset, grouping those coordinate triples by their three distinct syndrome points gives the equivalent weighted sum `sum c_p*c_q*c_(p+q)`. Repeated syndromes within a triple cannot cancel the third nonzero column, so these are all possibilities. A common permutation of the thirteen positions preserves `|Z|` by its bijection on three-element subsets.

## Constructive heavy-shape reduction

The preceding bounds give at most five heavy points without a distinguished triple, and at most four with a distinguished triple. All are distinct, nonzero and sum-free.

Any three distinct heavy points are independent. A nontrivial binary relation among them has one, two or three terms; these respectively contradict nonzeroness, distinctness or sum-freeness.

For four heavy points, take the first three as an independent basis. If the fourth is outside their span, all four are independent. If it is inside, write its unique binary coefficients in that basis. It is not zero, not a basis point, and not a sum of two heavy points. Its only remaining expression is the sum of all three. These give the independent shape or the circuit `{1,2,4,7}`. With a distinguished triple point, choose it as the first basis point; this retains its coordinate `1` in either case.

For five heavy points, start with any three. Their span can contain at most one additional heavy point, namely their full three-point sum, by the same eight-expression argument. Hence some fourth heavy point lies outside that span. These four are independent. If the fifth is outside their span, all five are independent. Otherwise its coefficient expression in the four-point basis has three or four nonzero terms: zero or one contradicts nonzeroness or distinctness, and two contradicts sum-freeness. Three coefficients give a four-point circuit plus the remaining independent point; reorder the four basis points so the three used ones come first, obtaining `{1,2,4,7,8}`. Four coefficients give the five-point circuit `{1,2,4,8,15}`.

This argument constructs all shapes through spans of only three or four independent vectors. It requires no enumeration of arbitrary `GL_5` matrices and no separate cardinality theorem for sum-free subsets of an abstract three-dimensional space.

For zero, one, two or three heavy points the independent shapes are immediate. Distinguishing the triple first gives the triple families with zero, one or two doubles. For one triple and three doubles the four-point argument gives the independent shape `{1;2,4,8}` or circuit shape `{1;2,4,7}`. These are exactly the fourteen shapes in the original proof.

## Extend using actual occupied singleton points

The chosen heavy basis spans all heavy points. The occupied syndrome points span the full five-dimensional space. If the current chosen independent list has span smaller than the full space, some occupied point is outside that span. Every heavy point is already inside, so this outside point is a singleton. Append it and repeat until there are five independent points.

The resulting basis defines an invertible syndrome coordinate map carrying the heavy basis to its first unit directions and the selected singleton extension to the remaining unit directions. The dependent heavy expressions remain those explicitly derived above. Consequently the singleton set contains the required complement units, has the exact remaining mass, excludes heavy points and heavy pair sums, obeys the triple exclusion, and has at most sixteen actual coordinate triangles. This establishes the exact necessary finite family domain.

After this reduction, exhaustive raw-choice coverage and checked transports remain separate finite obligations. Neither this proof nor the smaller within-class arguments assume those certificates have already passed Lean. No generator row is removed, even if it is zero or repeats another row.
