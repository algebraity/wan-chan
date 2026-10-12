# Constructive representative kernel and graph transport

This gives the exact linear-map composition used between the [generic graph-code bridge](../prefix_refined_output_code_bridge/proof.md), the finite syndrome cover and the representative failed trees in the [complete obstruction](proof.md). It permits repeated syndrome columns, zero generator rows and repeated generator rows. No lower bound on the rank of the input pair products is used.

All vector spaces below are over the actual binary field. A thirteen-coordinate vector has its ordinary Hamming weight. A permutation of those thirteen coordinates preserves that weight.

## The checked representative kernel

For a representative, let `H : F_2^13 -> F_2^5` have the thirteen saved syndrome columns. Let `K : F_2^8 -> F_2^13` have the eight saved kernel-generator columns. The finite certificate is required to check all of the following actual field statements:

1. The five distinct positions `h_0,...,h_4` satisfy `H(e_(h_i))=e_i`.
2. The eight distinct positions `f_0,...,f_7` satisfy `K(e_j)_(f_i)=delta_(i,j)`.
3. These two position sets are disjoint and their union is all thirteen positions.
4. `H(K(e_j))=0` for every `j`.

These are literal identity-minor, complement and zero-syndrome checks. All unchanged 2,431 representative certificates have these complementary minors. Their meanings still require kernel acceptance.

Linearity extends statement 4 to `HK=0`, so the image of `K` lies in `ker H`. Define `J(x)_i=x_(f_i)`. Statement 2 gives `JK=id`, hence `K` is injective.

To show it covers the entire kernel, take `x` with `Hx=0` and put `q=Jx`. The vector `y=x-Kq` lies in `ker H` and vanishes at all eight positions `f_i`. Statement 3 therefore gives

\[
y=\sum_{i=0}^4 y_{h_i}e_{h_i}.
\]

Applying statement 1 gives `Hy=\sum_i y_(h_i)e_i`. Since `Hy=0`, all five remaining coordinates vanish. Thus `y=0` and `KJx=x`. Consequently `K` is a genuine linear equivalence onto the actual kernel, with the explicit inverse `J` restricted to that kernel. This construction avoids any native rank assertion or unproved dimension count.

The thirteen saved profile rows must be the actual transpose encoding of `K`: profile row `i` has bit `j` equal to coordinate `i` of generator `K(e_j)`. A field dot product of that row with a label therefore equals coordinate `i` of `K` at that label. A zero or repeated profile row causes no problem for this identity or for injectivity of the entire eight-dimensional map.

## The actual common coordinate permutation

Let `sigma : F_2^13 -> F_2^5` be the original code's syndrome map. The generic bridge gives a linear equivalence

\[
\phi:\mathbb F_2^8\;\simeq\;\ker\sigma.
\]

The checked heavy cover, occupied singleton basis change, raw-choice cover and direct transport supply an actual invertible syndrome-coordinate map `M`. Their exact point-set and multiplicity equalities say that the multiset of the thirteen columns of `M sigma` equals the multiset of columns of the selected representative `H`.

For each syndrome vector, the positions carrying it in these two multisets have equal finite cardinality. Choose a bijection between the two position fibers. The fibers partition all thirteen positions, so the union of these bijections is a permutation `beta` of those positions. Choose its orientation so that representative position `i` corresponds to original position `beta(i)`:

\[
H(e_i)=M\bigl(\sigma(e_{\beta(i)})\bigr).
\]

Define the coordinate permutation `P` by `(Px)_i=x_(beta(i))`. Changing the summation index in the thirteen-coordinate expansion gives

\[
H(Px)=M(\sigma x).
\]

Because `M` and `P` are invertible, `P` restricts to a genuine linear equivalence from `ker sigma` onto `ker H`. It also preserves the actual thirteen-coordinate Hamming weight. Equal column multiplicities suffice; an exporter need not have supplied a preferred position permutation, and no positions are deleted or compressed.

## The tree's domain basis and true weights

Let `D : F_2^8 -> F_2^8` be the linear equivalence with the saved `domain_basis` columns. Its actual inverse is supplied by the separate [two-sided basis witness](representative_domain_inverse.md). The finite bindings must establish

\[
\operatorname{originalPoints}(q)=Dq,
\qquad
w(q)=\operatorname{wt}(K(Dq))
\]

for every actual eight-bit word `q`. Thus `w` is exactly the representative tree's true codeword weight after domain reordering. The saved profile-row dot products express the second equality directly through the preceding transpose identity. Agreement between two native arrays does not replace this actual field and weight meaning.

## Transport of the necessary graph embedding

The generic tensor-to-code bridge supplies an actual covector graph map `F_0` on the original label coordinates, with quotient projection `pi F_0=id`, and the certified lower-color inequality

\[
R(F_0(q))\leq\operatorname{wt}(\phi(q)).
\]

Here `R` is the checked actual inverse-minor lower-color table; exact native matrix ranks are not premises. Define the genuine linear equivalence

\[
Q=\phi^{-1}\circ P^{-1}\circ K\circ D
\]

from the tree's eight-dimensional domain to the original labels, where `K` is read as its equivalence onto `ker H` and the other maps are restricted to the indicated kernels. Set `F=F_0 Q`. Its quotient projection is `Q`, hence is invertible. Moreover,

\[
\begin{aligned}
R(F(q))
&\leq\operatorname{wt}(\phi(Qq))\\
&=\operatorname{wt}(P^{-1}(K(Dq)))\\
&=\operatorname{wt}(K(Dq))\\
&=w(q).
\end{aligned}
\]

This is precisely the representative failed-tree embedding predicate: quotient independence and the representative's true ordered color bounds. No original tensor coefficient or input primary assignment needs to be preserved by this code-coordinate argument.

The separately checked six-map normalization postcomposes `F` with a saved covector symmetry. Each such symmetry preserves `R` and induces an invertible map on the quotient. It therefore preserves this embedding predicate and supplies the normalized basis-image condition used by the trees. The checked conditional branch-cover theorem then refutes the resulting representative embedding.

Every map in the displayed composition has an explicit verified semantic source. This argument closes the representative/code transport step once those finite meanings, exhaustive covers, six-map normalization and all tree checks are formally accepted. It does not itself assert that the still separate global rank endpoint has been kernel checked.
