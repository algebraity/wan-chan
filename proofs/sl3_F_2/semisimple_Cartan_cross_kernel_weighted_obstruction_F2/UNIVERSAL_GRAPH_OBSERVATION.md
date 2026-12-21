# The graph-image bound has a field-independent proof

The isolated graph statement used in the small-residual obstruction is valid
over every field, even though the weighted code obstruction has additional
binary hypotheses. This observation does not transfer any global tensor-rank
bound to an extension field.

Let K be a field and let L:K^3→K^3 be invertible. Write its independent
coordinate linear forms as ell_0, ell_1, ell_2. Consider

`q(v) = (v_0 ell_1(v), v_0 ell_2(v), v_1 ell_0(v),
         v_1 ell_2(v), v_2 ell_0(v), v_2 ell_1(v))`.

The linear span of all q(v), as v ranges over K^3, has dimension at least
three.

First consider these six coordinates as homogeneous polynomials of degree
two. The polynomials X_0 ell_1 and X_0 ell_2 are independent, since the
polynomial ring is a domain and ell_1,ell_2 are independent. The same is true
of X_1 ell_0 and X_1 ell_2. If the span of all six polynomials had dimension
at most two, these two two-dimensional subspaces would coincide. Every
polynomial in that common subspace would be divisible by both X_0 and X_1.
A homogeneous polynomial of degree two divisible by both lies in the
one-dimensional space K X_0 X_1. This contradicts the dimension two of the
common subspace. Hence the six coordinate polynomials span dimension at
least three.

Evaluation on K^3 is injective on the space of homogeneous polynomials of
degree two over every field. Indeed write such a polynomial as the sum of
diagonal terms d_i X_i^2 and mixed terms a_ij X_i X_j. Evaluation at e_i
recovers d_i, and evaluation at e_i+e_j then recovers a_ij after subtracting
d_i+d_j. These formulas hold in characteristic two as well. Therefore the
linear relations among the six coordinate functions are exactly their
formal polynomial relations. Finite-dimensional duality identifies their
span dimension with the dimension of the span of q(K^3), proving the claim.

In particular the six output values at the three unit vectors and the three
pairwise unit-vector sums already span the complete image span. No
enumeration of GL3(K), field-size assumption, Boolean reduction or
square-equals-self identity is needed for this graph-image statement.

The current Lean file Graph.lean kernel-verifies the binary version as a
standalone theorem about every full-rank three-by-three binary matrix. It
does not yet formalize this general-field proof or the complete Cartan-code
obstruction, and it makes no extension-field claim about sl3.
