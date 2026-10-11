# Exact ordinary full-polynomial multiplication semantics

Status: the matching public `Polynomial.lean` and `LinearForms.lean` are kernel checked. This proof describes their mathematical scope; it does not certify any Boolean encoding or lower bound.

Let F=F3 and let V=F[x] of degree strictly below 6 and W=F[x] of degree strictly below 11. These are actual polynomial vector subspaces, not quotient rings. Their coefficient bases are respectively 1,x,...,x5 and 1,x,...,x10. Coordinate extraction therefore gives linear equivalences V≃F6 and W≃F11, with inverse a↦Σ a_i x^i and c↦Σ c_k x^k.

For a,b∈V, every monomial in ab has exponent at most 5+5=10. Thus their genuine polynomial product belongs to W. Distributivity and scalar multiplication in the polynomial ring show that this product is bilinear. No output coefficient is reduced, identified with another coefficient, or discarded.

In these bases its coefficient tensor is

T(i,j,k)=1 when i+j=k, and T(i,j,k)=0 otherwise,

for 0≤i,j<6 and 0≤k<11. Indeed x^i x^j=x^(i+j), including when i+j≥6. Consequently the k-th coefficient of the product is Σ_i Σ_j a_i b_j T(i,j,k).

An ordinary formula of length r has two independently chosen linear functionals α_s,β_s:V→F and independently chosen output vectors c_s∈W. There is no requirement that the two functionals coincide or that output coordinates have any prescribed relation to either input. Every functional α has a complete coordinate representation α(a)=Σ_i u_i a_i: choose u_i=α(x^i) and apply linearity to a=Σ_i a_i x^i. Conversely every six-coordinate row defines a linear functional. The same proof gives an eleven-coordinate dot representation of every output functional, when output contractions are considered.

Accordingly the ordinary formula identity is equivalent to the 396 coefficient equalities

Σ_s u_s(i) v_s(j) w_s(k)=T(i,j,k).

The forward implication evaluates the formula at the basis inputs x^i,x^j and extracts coefficient k. For the reverse implication expand the two dot evaluations, distribute the finite sums, exchange their order and use the coefficient equality separately at every (i,j,k). This proves the formula at every pair of genuine input polynomials and every output coordinate. The injectivity of the output-coordinate map gives equality in the polynomial ring itself.

The field F3 is represented by the actual ring `ZMod 3`. Each scalar has a unique representative in Fin3, with values 0,1,2 interpreted modulo 3. This coordinatewise completeness applies independently to all six first-input coordinates, six second-input coordinates and eleven output coordinates of each term. It does not enumerate output words, impose projective normalization, turn 2 into a Boolean value, or replace addition by XOR.

For a length bound r≤14 one may append 14-r zero-output summands; all coefficient equalities and the actual polynomial identity remain valid. Any later normalization or auxiliary Boolean encoding must supply its own existence and completeness proof after this unrestricted ordinary representation. The checked semantics alone neither establishes a lower rank nor proves satisfiability equivalence for an unreviewed CNF generator.

Matching public sources: [Polynomial.lean](../../../lean/P_6_3/encoding_semantics/Polynomial.lean), [LinearForms.lean](../../../lean/P_6_3/encoding_semantics/LinearForms.lean), [semantics.md](../../../lean/P_6_3/encoding_semantics/semantics.md), and [verification.json](../../../lean/P_6_3/encoding_semantics/verification.json).

The subsequent public [Gates.lean](../../../lean/P_6_3/encoding_semantics/Gates.lean),
[SumChain.lean](../../../lean/P_6_3/encoding_semantics/SumChain.lean),
[Circuit.lean](../../../lean/P_6_3/encoding_semantics/Circuit.lean),
[ZeroPadding.lean](../../../lean/P_6_3/encoding_semantics/ZeroPadding.lean) and
[Complete.lean](../../../lean/P_6_3/encoding_semantics/Complete.lean) now close
the complete one-hot baseline. The complete circuit-existence equivalence
includes zero padding and both unrestricted field-to-Boolean extension and
Boolean-to-field soundness. See the matching semantic review and exact
emitter audit; no search outcome is asserted by these results.
