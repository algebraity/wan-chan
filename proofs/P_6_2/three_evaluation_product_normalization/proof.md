# Three rational evaluation products in an ordinary binary formula

Status: complete constructive analytic proof for Agent 3 formalization. Actual field shape, exact Boolean clauses and joint baseline auxiliary extension must be kernel-closed before solver use. No lower-rank premise is needed.

Let \(F=\mathbb F_2\), with input coefficient space \(F^6\) and output space \(F^{11}\). The genuine full product has coefficient slices \(T_k(i,j)=[i+j=k]\), retaining degrees zero through ten. Suppose an arbitrary ordinary exact sixteen-slot formula exists. Write its independent input rows as \(u_s,v_s\), its outputs as \(c_s\), and its ordinary product matrices as \(R_s=u_s\otimes v_s\), so \(T_k=\sum_s c_s(k)R_s\). Zero or repeated factors are allowed.

Define three actual output functionals
\[
\eta_0(c)=c(0),\qquad \eta_\infty(c)=c(10),\qquad
\eta_1(c)=\sum_{k=0}^{10}c(k).
\]
Their contractions are the rank-one matrices
\[
Q_0=e_0\otimes e_0=T_0,\qquad
Q_\infty=e_5\otimes e_5=T_{10},\qquad
Q_1=\mathbf1\otimes\mathbf1=\sum_{k=0}^{10}T_k.
\]
The last equality holds entrywise because exactly one \(T_k(i,j)\) equals one for each actual input-index pair. These three matrices are independent: in a relation, entry \((0,1)\) first forces the coefficient of \(Q_1\) to zero; entries \((0,0)\) and \((5,5)\) then force the other two coefficients to zero.

## Constructive one-position exchange

For a new evaluation \(\eta\) with contraction \(Q=p\otimes q\), put \(\lambda_s=\eta(c_s)\). Exactness gives \(Q=\sum_s\lambda_sR_s\). Suppose some earlier selected positions \(J\) have their fixed matrices \(Q_j\), and each earlier evaluation row is canonical: \(\eta_j(c_s)=[s=j]\).

The next independent \(Q\) lies outside the span of the earlier matrices. If every unselected \(\lambda_s\) were zero, the displayed contraction would express \(Q\) in that span. Thus an unselected position \(i\) has \(\lambda_i\ne0\), which means \(\lambda_i=1\) in the actual field \(F\).

Replace its input factors by \(p,q\), retain \(c'_i=c_i\), and set
\[
c'_s=c_s+\lambda_s c_i\qquad(s\ne i).
\]
The new coefficient formula equals the old one in every output coordinate. Indeed the coefficient of \(c_i\) contributed by the replaced position and all added corrections is
\[
Q+\sum_{s\ne i}\lambda_sR_s=R_i,
\]
since \(Q=R_i+\sum_{s\ne i}\lambda_sR_s\) and equal summands cancel in characteristic two. All unchanged contributions retain their old values.

The new evaluation row is canonical: \(\eta(c'_i)=1\), and for \(s\ne i\), \(\eta(c'_s)=\lambda_s+\lambda_s=0\). Earlier canonical evaluation rows persist, since \(i\) is unselected and hence \(\eta_j(c_i)=0\) for every earlier \(j\). Earlier selected product matrices are untouched. A whole-triple swap places this selected term in the next designated prefix position while fixing all earlier selected positions. The swap moves both independent rows and the attached output together and merely reindexes the coefficient sums.

Apply this exchange successively in the order \(0,\infty,1\). The resulting exact formula fixes its first three input pairs to
\[
(e_0,e_0),\qquad(e_5,e_5),\qquad(\mathbf1,\mathbf1),
\]
with mask words \(1,32,63\), respectively. Its three output evaluation rows are \(\eta_0(c_s)=[s=0]\), \(\eta_\infty(c_s)=[s=1]\), and \(\eta_1(c_s)=[s=2]\). Only the inserted pairs are equal; the other first and second input rows remain independent ordinary factors.

## Cleaning zero inputs without an assumed lower bound

At any position with zero first or zero second input row, the term contributes zero. Replace both inputs there by \(e_5\) and its output by zero. This preserves every coefficient sum. Such a position cannot be one of the three selected prefix positions, whose fixed input rows are nonzero. At an unselected position all three canonical output evaluations are zero; replacing its output by zero preserves them. Thus the new exact formula has nonzero first and second rows at all sixteen positions, while output zero remains permitted. No minimality theorem, lower bound sixteen or nonzero-output hypothesis enters this construction. There is no nontrivial scalar normalization over \(F_2\).

## Precise field shape and Boolean meaning

Every hypothetical exact sixteen-slot formula consequently has a same-length exact formula satisfying:

1. Positions zero, one and two have first and second masks \(1,32,63\), respectively.
2. Every first and second input row is nonzero.
3. Every output has constant coefficient \([s=0]\) and degree-ten coefficient \([s=1]\).
4. Every full output coefficient sum equals \([s=2]\).

With the endpoints fixed, condition four is equivalent to the middle-coordinate parity
\[
\sum_{k=1}^{9}c_s(k)=
\begin{cases}1,&s=0,1,2,\\0,&s=3,\ldots,15.\end{cases}
\]
For instance, at position zero the constant coefficient contributes one, while its full evaluation at one is zero, so its middle sum must be one. The same reasoning applies at position one; at position two both endpoints vanish and its full sum is one. Every tail has all three evaluations zero. This is genuine binary field addition, correctly represented by XOR, and retains all eleven output coefficients. It does not force the selected whole output vectors to be coordinate unit vectors.

An exact Boolean emitter may use the already allocated sixteen primary rows, fix the thirty-six selected input bits and thirty-two output endpoint bits, add a six-positive-bit nonzero clause for each of the thirty-two input rows, and constrain the sixteen nine-bit middle XORs to the displayed values through exact gates. Clauses on selected rows may be redundant but remain valid. Every gate state must have a disjoint fresh interval and represent the actual parity of its indicated prefix. Concrete literal counts, gate order and variable allocation belong to the independent emitter audit; this proof authorizes no particular numbering.

For joint baseline completeness, first construct the new exact formula by the exchanges and cleanup. Then reconstruct the full baseline Boolean coefficient circuit and all its product/XOR states from that same formula's new primary values. Extend each fresh middle-parity chain by its actual prefix XORs. Baseline exactness, the selected masks, nonzero-input clauses, endpoint bits and parity constraints all then hold simultaneously. Previous auxiliary values are not assumed to survive the formula reconstruction. Conversely any model of the enlarged baseline projects to a baseline model, so the augmented existential model statement is equivalent to ordinary length-at-most-sixteen existence after checked zero padding. Every arbitrary ordinary formula of length below sixteen is included through padding before this normalization.

Only the thirteen complete unselected triples at positions three through fifteen may subsequently be sorted without moving this prefix. [The separate tail-order proof](../tail_sorting/proof.md) states the required permutation and comparator extension. It supplies no independent ordering of the second factor list.
