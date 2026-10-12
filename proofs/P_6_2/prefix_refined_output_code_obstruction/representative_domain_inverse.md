# Actual inverse columns for the representative domain changes

This is an additive finite-verification witness for the domain reordering in the [complete graph obstruction](proof.md). It does not change any representative code, tree, weight or candidate condition.

For a saved representative, let `d_0,...,d_7` be the eight actual binary label vectors in `domain_basis`. Define the linear map

\[
D(q)=\sum_{i=0}^7 q_i d_i
\qquad(q\in\mathbb F_2^8).
\]

The tree's saved `original_points` array is required to equal `D(q)` for every actual eight-bit word `q`. Its ordered weight at `q` is the Hamming weight of the representative's actual thirteen-coordinate codeword at `D(q)`. These are exact field and integer statements. The native source arrays do not establish them without their separate checked meanings.

The additive certificate gives eight actual vectors `n_0,...,n_7`. Let `N` be the linear map with these images on the eight standard basis vectors. Check all sixteen actual basis identities

\[
D(n_i)=e_i,\qquad N(d_i)=e_i
\qquad(i=0,...,7).
\]

For any `q`, linearity and the expansion `q=\sum_iq_i e_i` give

\[
DN(q)=\sum_iq_iDN(e_i)=q,
\qquad
ND(q)=\sum_iq_iND(e_i)=q.
\]

Thus `D` is a genuine binary linear equivalence with inverse `N`. Checking these two sets of basis identities replaces a pairwise comparison of all 256 saved images. It assumes no native inversion or rank computation. Every supplied vector is checked to be an actual eight-bit field vector before use.

The representative kernel generator map is separately checked to be a linear equivalence onto the actual syndrome kernel using its identity minor and actual zero-syndrome identities. Precomposing that map with `D` therefore still parametrizes every kernel codeword exactly once. A graph map defined on the representative's original label coordinates can consequently be precomposed with `D`, and its quotient projection remains invertible. The true ordered weight bound becomes precisely the tree's saved weight function. Conversely, composing with `N` reverses this coordinate change.

The certificate follows the unchanged representative-case order. Each entry explicitly includes its case index; the checker must bind that index to the same representative `domain_basis` and to the corresponding tree's `original_points` and ordered weights. These inverse witnesses do not replace those latter bindings, the representative H/G checks, exhaustive syndrome coverage or failed-tree completeness.

An exporter can discover `n_i` by finding the preimage of `e_i` in the saved array. Correctness uses only the actual sixteen basis identities and the generic linearity argument above. Only after those checks and the adjoining semantic bridges are kernel accepted may these data participate in the rank lower bound.
