# Natural convolution checks certify actual polynomial transports

Status: complete analytic explanation matching Agent 3's new `NatTransportCheck.lean` draft; generic kernel check and the 48 actual finite transform checks are tracked separately. This proof approves no search packet or rank conclusion on its own.

Use the actual full product \(\mathbb F_3[x]_{<6}\times\mathbb F_3[x]_{<6}\to\mathbb F_3[x]_{<11}\). For input coefficient vectors \(a,b\) and each output degree \(k\),

\[
(ab)_k=\sum_{i=0}^{5}a_i\,\operatorname{sparse}(b,i,k),
\]

where \(\operatorname{sparse}(b,i,k)=b_{k-i}\) when \(i\le k\) and \(k-i<6\), and zero otherwise. This is the [actual sparse product identity](../sparse_product_minor_check/proof.md): in the defining inner sum, the unique potentially contributing second-input index is \(k-i\). It retains every output degree 0 through 10 and every coefficient in \(\mathbb F_3\), including 2.

Let \(P\) be an actual six-by-six input matrix and \(Q\) an actual eleven-by-eleven output matrix. For input monomial basis vectors \(e_i,e_j\), the coefficients of \(Pe_i\) are \(P_{a,i}\), and similarly for \(Pe_j\). Thus

\[
\bigl((Pe_i)(Pe_j)\bigr)_k
=\sum_{\substack{0\le a<6\\0\le k-a<6}}P_{a,i}P_{k-a,j}.
\]

The explicit condition includes \(a\le k\), so natural-number subtraction never replaces an invalid negative index by a valid zero index. The untransformed product is \(e_{i+j}\), and \(0\le i+j\le10\); therefore

\[
\bigl(Q(e_i e_j)\bigr)_k=Q_{k,i+j}.
\]

These formulas are literal basis-product identities for the actual input/output dimensions. They do not use a quotient, a truncation, or the old equal-input/output dimension symmetries.

Replace each actual field coefficient by its unique natural representative in \(\{0,1,2\}\). Suppose, for all actual indices \(i,j,k\), the six-term natural sparse convolution satisfies

\[
\left(\sum_{a=0}^{5}\operatorname{val}(P_{a,i})
\operatorname{sparseNat}(\operatorname{val}(P_{\bullet,j}),a,k)\right)\bmod3
=\operatorname{val}(Q_{k,i+j})\bmod3.
\]

Natural-number casts preserve finite sums and products, and casting a field element's representative returns that element. The checked modulo-three dot-product bridge therefore proves the preceding basis-product equality over the actual field. Equality at every output coordinate gives

\[
(Pe_i)(Pe_j)=Q(e_i e_j)
\]

for all basis indices. This is the frozen `ProductTransport` interface. The checked bilinear expansion then proves \((Pa)(Pb)=Q(ab)\) for every pair of actual inputs. The generic checker uses no outside claim that a list of matrices forms a group.

To apply such a transform to a formula, a separately verified actual output matrix \(J\) must satisfy \(JQ=I\). The [natural matrix inverse bridge](../sparse_product_minor_check/proof.md) proves that identity from the corresponding natural modular dot-product checks. The frozen [formula transport theorem](../../../lean/P_6_3/compact_support_averaging_lower_bound/Transport.lean) then precomposes both independent input covectors with \(P\) and compensates each output by \(J\), preserving exact ordinary full multiplication. Input invertibility or an inverse for a later inclusion matrix is not needed by this theorem.

The finite scope consists of the original 48 explicitly retained compact transports. Each record must pass all \(6\cdot6\cdot11=396\) natural sparse convolution equations and its actual left output-inverse identity. The generic soundness theorem does not prove those 19,008 individual coefficient equations merely by defining their predicate. The finite record coverage and original source/object bindings must also be authenticated. Only after these obligations are checked may the transforms support the compact hyperplane cover, same-color pair witnesses, or the additional representative-plane cover.

The matching Lean interfaces are `fullProduct_sparse_convolution`, `productDegree`, `matrix_mulVec_single`, `fullProduct_single`, `NatProductTransport`, and `nat_product_transport_sound` in namespace `TanukiP63.Support`. The actual field matrices remain the same original matrices; the natural checker is a sound way to prove their field identities efficiently.
