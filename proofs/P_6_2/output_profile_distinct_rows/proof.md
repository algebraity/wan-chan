# At least eleven distinct nonzero rows in the thirteen-row output profile

Status: complete analytic coding argument with a small finite mask certificate. Certified use requires formal verification of the generic coding argument, its literal finite bindings and the exact comparator extension. This is a necessary condition on the [standalone profile](../output_profile_projection/proof.md), not a refutation of that profile.

Let \(x_0,\ldots,x_{12}\in F_2^8\) be thirteen rows satisfying all 255 [quotient support bounds](../output_quotient_tail_support/proof.md):

\[
\operatorname{wt}(q):=\#\{s:q\cdot x_s=1\}\geq L_q\qquad(0\ne q\in F_2^8).
\]

The actual saved lower numbers have \(L_q\geq2\). The six and only six masks with \(L_q=2\) are

\[
B_2=\{1,73,146,170,219,255\}.
\]

They contain exactly one binary projective line, namely \(\{73,146,219\}\), because these three masks XOR to zero and no other three distinct members of \(B_2\) XOR to zero. The remaining three masks are \(1,170,255\). Write \(B_{\leq3}=\{q\ne0:L_q\leq3\}\), a set of 26 masks. The following finite fact is checked by [certificate.json](certificate.json) against the unchanged original lower table: for each pair of distinct \(a,b\in\{1,170,255\}\), every coset of

\[
S_{a,b}=\operatorname{span}_{F_2}\{73,146,a,b\}\subset F_2^8
\]

contains at most five members of \(B_{\leq3}\). Each of these three spaces has dimension four. This finite assertion concerns actual eight-coordinate addition, represented by bitwise XOR; no graph-isomorphism or rank-finding program supplies a premise.

## Collapse repeated rows and form a syndrome quotient

Since every nonzero mask has positive weight, the rows span \(F_2^8\): otherwise a nonzero linear functional would annihilate their span and have weight zero. List the distinct nonzero rows as \(v_1,\ldots,v_m\), with positive multiplicities \(n_1,\ldots,n_m\). Zero rows are omitted from this list. Let \(N=\sum_i n_i\leq13\). The map

\[
\phi:F_2^8\longrightarrow F_2^m,\qquad
\phi(q)=(q\cdot v_i)_{i=1}^m
\]

is injective, and its image \(U\) has dimension eight. Thus \(m\geq8\). The quotient \(W=F_2^m/U\) has dimension \(m-8\); denote its quotient map by \(\sigma\). For every vector \(y\in U\), its unique preimage \(q\) has profile weight \(\sum_i n_i y_i\), viewing each actual field bit as zero or one in that integer sum.

Call an index a singleton when \(n_i=1\), and let \(s\) be the number of such indices. All other positive multiplicities are at least two, so

\[
N\geq s+2(m-s)=2m-s,\qquad s\geq2m-13.
\]

For a singleton index \(i\), the syndrome \(\sigma(e_i)\) is nonzero. If it were zero, \(e_i\in U\) would have a nonzero preimage \(q\) of weight one, contradicting \(L_q\geq2\).

For any two singleton indices with equal syndrome, \(e_i+e_j\in U\), and its unique nonzero preimage \(q_{ij}\) has weight two. Therefore \(q_{ij}\in B_2\). Distinct unordered pairs give distinct masks because their actual coordinate vectors \(e_i+e_j\) differ and \(\phi\) is injective. For three singleton indices in one syndrome class,

\[
q_{ij}+q_{jk}=q_{ik},
\]

so their three masks form a binary projective line inside \(B_2\).

It follows that a singleton syndrome class has at most three members. Four members would produce two different triangle lines from triples sharing one pair; the labels of the other pairs are distinct, whereas \(B_2\) has only one line. There is also at most one singleton class of size three: two such classes would give disjoint sets of three pair labels, each equal to the unique line, which is impossible.

## Rule out eight, nine and ten distinct nonzero rows

If \(m=8\), the quotient \(W\) is zero. Every singleton would have zero syndrome, so there are no singletons. This forces \(N\geq16\), contradicting \(N\leq13\).

If \(m=9\), the quotient has one nonzero vector. There are at least five singletons, all with that same nonzero syndrome. Their ten unordered pairs give ten distinct masks in the six-element set \(B_2\), a contradiction.

If \(m=10\), the quotient is two-dimensional and has exactly three nonzero syndrome vectors. There are at least seven singletons. Each syndrome class has size at most three, at most one has size three, and the other two have size at most two. Therefore there are exactly seven singletons, distributed among the three nonzero syndromes as \(3,2,2\).

Let the size-three class have indices \(i_0,i_1,i_2\), the next class \(j_0,j_1\), and the last class \(k_0,k_1\). The size-three class's pair labels are exactly \(73,146,219\). Put

\[
a=\phi^{-1}(e_{j_0}+e_{j_1}),\qquad
b=\phi^{-1}(e_{k_0}+e_{k_1}).
\]

These two masks are distinct members of \(B_2\) outside the unique line, because every unordered pair's label is distinct. Thus \(a,b\) are two of \(1,170,255\).

The three nonzero vectors of the two-dimensional syndrome quotient sum to zero. Hence each of the twelve vectors

\[
e_i+e_j+e_k,\qquad
i\in\{i_0,i_1,i_2\},\quad
j\in\{j_0,j_1\},\quad
k\in\{k_0,k_1\}
\]

belongs to \(U\). They are distinct and have twelve distinct nonzero preimages. All their coordinates are singleton indices, so each preimage has profile weight three and belongs to \(B_{\leq3}\).

Fix the preimage \(t\) of \(e_{i_0}+e_{j_0}+e_{k_0}\). The difference of any other triple vector from this fixed one is a sum of a pair within each syndrome class. Its preimage therefore belongs to \(\operatorname{span}\{73,146,a,b\}=S_{a,b}\). All twelve triple preimages lie in the one coset \(t+S_{a,b}\). The saved finite bound says that coset contains at most five members of \(B_{\leq3}\), contradicting the twelve distinct ones just constructed.

Thus \(m\leq10\) is impossible, proving

\[
\boxed{\#\{\text{distinct nonzero profile rows}\}\geq11.}
\]

Zero rows and repeated rows were permitted throughout; the conclusion follows from the actual support inequalities. No ordinary-rank minimality or nonzero-output assumption was used.

## Exact adjacent-equality clauses for the sorted profile

In the [sorted standalone profile](../output_profile_row_sorting/proof.md), let \(E_s\) state that adjacent eight-bit rows \(s,s+1\) agree, for \(s=0,\ldots,11\). In a nondecreasing list, every distinct row appears in one contiguous block. Therefore the number of distinct rows equals \(13-\sum_s E_s\). There are at least eleven distinct nonzero rows and hence at least eleven distinct rows in total, so \(\sum_sE_s\leq2\).

The existing eight-bit comparator's \(p_0\) is forced by its exact gates to indicate equality of coordinates seven through one. For each adjacent pair, allocate a fresh exact XOR state \(d_0=x_0\mathbin{\mathrm{xor}}y_0\) and a fresh exact AND state \(E=p_0\land\neg d_0\). This uses the actual old comparator auxiliary. Every old satisfying sorted profile assignment forces \(E\) to equal actual eight-bit equality. Add one negative clause \(\neg E_i\lor\neg E_j\lor\neg E_k\) for every three-element subset of the twelve adjacent-pair indices. These 220 clauses are exactly the condition that at most two equalities hold.

The extension retains every old primary, parity-DAG and comparator value and chooses only these 24 new exact states. The proved distinct-row lower bound makes all the new cardinal clauses true. Projection recovers the old profile assignment. The exact packet adds 48 ternary XOR clauses, 36 AND clauses and 220 ternary equality-cardinality clauses: 24 variables, 304 clauses and \(48\cdot3+12\cdot7+220\cdot3=888\) signed literals. Certified use requires the actual finite lower-table binding, coding theorem, old high-bit equality state, new low-bit XOR and full set of 220 index triples to match this proof.
