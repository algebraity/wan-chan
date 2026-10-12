# At least twelve distinct nonzero output-profile rows

Status: complete analytic coding proof with a finite actual-mask certificate. Formal verification of the generic coding argument, the saved finite bindings and the exact Boolean extension is required for certified use. This strengthens the [eleven-row obstruction](../output_profile_distinct_rows/proof.md); it does not refute the thirteen-row profile.

Let \(x_0,\ldots,x_{12}\in F_2^8\) satisfy all 255 [quotient support inequalities](../output_quotient_tail_support/proof.md):

\[
 \operatorname{wt}(q)=\#\{s:q\cdot x_s=1\}\geq L_q\quad(q\ne0).
\]

Define \(B_j=\{q\ne0:L_q\leq j\}\). All lower numbers are at least two. The saved table gives

\[
 B_2=\{1,73,146,170,219,255\},\qquad |B_3|=26,\quad |B_4|=107.
\]

Actual eight-bit vector addition is bitwise XOR. The only three distinct members of \(B_2\) summing to zero are \(73,146,219\). Write \(S_2=\operatorname{span}\{73,146\}\), whose three nonzero vectors are this line, and write \(A=\{1,170,255\}\). The additive [certificate](certificate.json) binds all lower numbers to the unchanged original output certificate and records these finite facts:

1. Every coset of \(S_2\) other than \(S_2\) itself contains at most one member of \(B_3\).
2. For every two distinct \(a,b\in B_2\), each coset of \(\operatorname{span}\{a,b\}\) contains at most three members of \(B_3\).
3. For each \(a\in A\), each coset of \(\operatorname{span}\{73,146,a\}\) contains at most four members of \(B_3\).
4. Every coset of \(S_5=\operatorname{span}\{73,146,1,170,255\}\) contains at most 21 members of \(B_4\). This space has dimension five.

[verify.py](verify.py) checks every saved actual member and coset partition against the original lower table. These four finite assertions require no classification or rank-finding premise.

## Singleton syndromes

List the distinct nonzero rows as \(v_1,\ldots,v_m\), with multiplicities \(n_i\geq1\), and let \(N=\sum_i n_i\leq13\). Zero rows are omitted. The rows span \(F_2^8\), because otherwise a nonzero covector would have weight zero. Thus

\[
 \phi:F_2^8\longrightarrow F_2^m,\qquad \phi(q)_i=q\cdot v_i
\]

is injective, its image \(U\) has dimension eight, and \(m\geq8\). Put \(W=F_2^m/U\) and denote its quotient map by \(\sigma\). Its dimension is \(m-8\). Every \(y\in U\) has a unique preimage \(q\), with actual integer profile weight \(\sum_i n_i y_i\).

An index is a singleton if \(n_i=1\). Their number \(s\) satisfies

\[
 N\geq s+2(m-s),\qquad s\geq2m-13.
\]

Every singleton syndrome \(\sigma(e_i)\) is nonzero, since a zero syndrome would give a nonzero preimage of profile weight one. Two singleton indices of the same syndrome give \(e_i+e_j\in U\), whose nonzero preimage lies in \(B_2\). Different unordered pairs have different preimages. Three singletons with the same syndrome give a triangle of pair labels satisfying \(q_{ij}+q_{jk}=q_{ik}\), so their labels are the unique line \(73,146,219\). Consequently every singleton syndrome class has size at most three, and at most one class has size three: four members give two different lines, and two size-three classes give disjoint copies of the same unique line.

## Exclude eight, nine and ten row types

If \(m=8\), \(W=0\), so there are no singleton indices and \(N\geq16\), impossible. If \(m=9\), the one-dimensional quotient has a single nonzero syndrome. It would hold at least \(s\geq5\) singletons, contrary to the class-size bound.

If \(m=10\), the quotient has three nonzero syndromes. At least seven singletons force the exact class sizes \(3,2,2\). Choose all three members of the first class, both members of the second, and one fixed member of the third. The three syndromes sum to zero, so the resulting six distinct three-coordinate vectors belong to \(U\). Their preimages are six distinct members of \(B_3\). The first class's pair labels generate \(S_2\). The second class's pair label \(a\) belongs to \(A\), because it is distinct from all first-class pair labels. Differences between the six preimages lie in \(\operatorname{span}\{73,146,a\}\). They therefore lie in one coset of that space, contradicting its \(B_3\) bound of four. This is the smaller three-dimensional coset obstruction for the ten-row case.

## A line cannot meet two doubled singleton classes

Now assume \(m=11\), so \(W\) is three-dimensional and has seven nonzero vectors. There are at least nine singletons. Let \(T\) be the occupied nonzero singleton syndromes. If two distinct classes at \(p,q\in T\) each have at least two members, and the class at \(p+q\) is also occupied, select two members in each of the first two classes and one fixed member in the third. Their four three-coordinate vectors have syndrome zero. Their four distinct preimages have profile weight three and belong to \(B_3\).

Let \(a,b\in B_2\) be the pair labels of the two selected pairs. They are distinct, because their actual coordinate pairs differ. The four triple preimages lie in one coset of \(\operatorname{span}\{a,b\}\): changing either selected index adds its pair label. The saved bound of three contradicts their number four. Thus

\[
 p,q\text{ in classes of size at least two}\quad\Longrightarrow\quad p+q\notin T.
\]

Suppose first that no class has size three. Let \(D\subseteq T\) be the classes of size two; then \(s=|T|+|D|\). The displayed exclusion implies \(|T|+|D|\leq8\), as follows. With \(|D|\leq1\) the conclusion follows from \(|T|\leq7\). With \(|D|=2\), their sum is one of the seven nonzero points outside \(T\), so \(|T|\leq6\). With \(|D|\geq3\), the three distinct pairwise sums of any three distinct members of \(D\) all lie outside \(T\), so \(|T|\leq4\). Also \(|D|\leq4\): fix \(p\in D\); the other six nonzero points occur in three pairs \(\{q,p+q\}\), and \(D\) contains at most one point from each pair, since otherwise their sum \(p\) belongs to \(T\). Hence in this last case \(|T|+|D|\leq4+4=8\). This contradicts \(s\geq9\).

## The remaining four-class configuration

There must therefore be one size-three class, at syndrome \(p\). Its three pair labels generate \(S_2\). If two other occupied classes occur at \(q\) and \(p+q\), select one fixed member from each of them and all three members of the size-three class. The resulting three vectors belong to \(U\), have three distinct preimages in \(B_3\), and those preimages lie in one coset of \(S_2\).

This coset is not \(S_2\) itself. Indeed, \(\phi(S_2)\) consists of zero and the three pair vectors supported only inside the size-three class. Each selected triple vector has nonzero coordinates in the two other classes and hence is not in \(\phi(S_2)\). The saved bound of one for every outside coset contradicts the three preimages.

Thus \(T\) contains at most one point from each of the three pairs \(\{q,p+q\}\) outside \(p\), so \(|T|\leq4\). All other classes have size at most two. At least nine singletons now force exactly four occupied classes, with sizes \(3,2,2,2\). There is no three-point line among these four syndromes: lines through \(p\) were just excluded; a line of the three other classes is excluded by the doubled-class argument. Four such nonzero points in \(F_2^3\) sum to zero. To see this directly, any three of them are independent, and the fourth can be neither one of those three nor their three pairwise sums; in their three-dimensional span its only remaining nonzero value is their threefold sum.

The three pair labels inside the size-three class are the unique line, and the three labels of the three doubled classes are precisely \(1,170,255\). They are all distinct because the coordinate pairs differ, so together these six labels exhaust \(B_2\).

Choose one member from each of the four classes. Their syndromes sum to zero, so each of the \(3\cdot2\cdot2\cdot2=24\) distinct four-coordinate vectors belongs to \(U\). Their unique preimages are 24 distinct nonzero members of \(B_4\). Fix one choice. Every other choice differs by pair vectors within the four classes, whose preimages lie in the span of all six \(B_2\) labels, namely \(S_5\). All 24 preimages therefore lie in one coset of \(S_5\), contradicting the saved maximum of 21.

All possibilities with \(m\leq11\) are impossible. We have proved

\[
 \boxed{\#\{\text{distinct nonzero profile rows}\}\geq12.}
\]

Zero and repeated rows were allowed throughout. The proof uses the actual output-profile inequalities alone and does not assume ordinary rank minimality, nonzero individual outputs, or any input-factor identities.

## Sorted-profile clauses

For a nondecreasing thirteen-row profile, let \(E_s\) indicate exact eight-bit equality of rows \(s,s+1\), for \(s=0,\ldots,11\). Each distinct row occupies one contiguous block, so the total number of distinct rows is \(13-\sum_sE_s\). There are at least twelve distinct nonzero rows and hence at least twelve distinct rows in all. Thus at most one adjacent equality holds.

For each adjacent pair, retain the old comparator's exact \(p_0\), which indicates equality of coordinates seven through one. Add the exact XOR state \(d_0=x_0\mathbin{\mathrm{xor}}y_0\) and exact AND state \(E=p_0\land\neg d_0\). Add the 66 binary clauses \(\neg E_i\lor\neg E_j\) for all \(i<j\). These clauses express at most one equality. There are 24 new variables, 48 XOR clauses, 36 AND clauses and 66 exclusion clauses: 150 clauses with \(48\cdot3+12\cdot7+66\cdot2=360\) signed literals.

Every old satisfying sorted profile assignment extends by these forced gate values, and the theorem makes all new exclusion clauses true; all old primary, DAG and comparator values remain unchanged. If exact equality states were already added for the eleven-row result, they can be reused and the stronger cardinal requirement adds only the 66 binary exclusions, with no new variables. Certified use requires the appropriate old equality or comparator bindings and a theorem for this exact quantified extension, rather than a new independent sorting of another row family.
